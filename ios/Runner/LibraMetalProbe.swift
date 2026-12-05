import Accelerate
import CryptoKit
import Flutter
import Foundation
import Metal
import MetalPerformanceShaders

// Device-only comparison of the first feed-forward block in the pinned FP32 Predictor.
// Weights stay resident for both trials. Each GPU timing includes submission and the
// wait for the output, as required when returning to the rest of the CPU graph.
final class LibraMetalProbe: NSObject, FlutterPlugin {
    private let queue = DispatchQueue(label: "sonarpad.libra.metal-probe", qos: .userInitiated)

    private let channel: FlutterMethodChannel

    private init(channel: FlutterMethodChannel) { self.channel = channel }

    static func register(with registrar: FlutterPluginRegistrar) {
        let channel = FlutterMethodChannel(name: "sonarpad/libra_metal_probe", binaryMessenger: registrar.messenger())
        registrar.addMethodCallDelegate(LibraMetalProbe(channel: channel), channel: channel)
    }

    func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        if call.method == "callbacks" {
            let create: @convention(c) (UnsafePointer<CChar>) -> UnsafeMutableRawPointer? = { path in
                autoreleasepool {
                    guard let block = try? LibraMetalProbe.makeBlock(URL(fileURLWithPath: String(cString: path))) else { return nil }
                    return Unmanaged.passRetained(block).toOpaque()
                }
            }
            let run: @convention(c) (UnsafeMutableRawPointer, UnsafePointer<Float>, UnsafeMutablePointer<Float>) -> Int32 = { handle, input, output in
                autoreleasepool {
                    let block = Unmanaged<Block>.fromOpaque(handle).takeUnretainedValue()
                    if !block.gpuFailed {
                        if block.gpu(input, output) == nil { return 1 }
                        block.gpuFailed = true
                    }
                    block.cpu(input, output)
                    return 0
                }
            }
            let release: @convention(c) (UnsafeMutableRawPointer) -> Void = { handle in
                Unmanaged<Block>.fromOpaque(handle).release()
            }
            result([unsafeBitCast(create, to: Int.self), unsafeBitCast(run, to: Int.self),
                    unsafeBitCast(release, to: Int.self)])
            return
        }
        guard call.method == "compare", let path = call.arguments as? String else {
            result(FlutterMethodNotImplemented)
            return
        }
        queue.async {
            let response = Self.compare(URL(fileURLWithPath: path)) { stage in
                DispatchQueue.main.async { self.channel.invokeMethod("stage", arguments: stage) }
            }
            // Only plain channel values cross queues, including on failure.
            DispatchQueue.main.async { result(response) }
        }
    }

    private struct Failure: LocalizedError {
        let reason: String
        init(_ reason: String) { self.reason = reason }
        var errorDescription: String? { reason }
    }

    private final class Block {
        let device: String
        let gpu: (UnsafePointer<Float>, UnsafeMutablePointer<Float>) -> String?
        let cpu: (UnsafePointer<Float>, UnsafeMutablePointer<Float>) -> Void
        // The native Predictor serializes access to this block and its scratch vectors.
        var gpuFailed = false

        init(device: String, gpu: @escaping (UnsafePointer<Float>, UnsafeMutablePointer<Float>) -> String?,
             cpu: @escaping (UnsafePointer<Float>, UnsafeMutablePointer<Float>) -> Void) {
            self.device = device
            self.gpu = gpu
            self.cpu = cpu
        }
    }

    private static func makeBlock(_ url: URL) throws -> Block {
        guard let device = MTLCreateSystemDefaultDevice(), MPSSupportsMTLDevice(device),
              let queue = device.makeCommandQueue() else { throw Failure("Metal/MPS unavailable") }

        // Offsets and row-major shapes of onnx::MatMul_1497 ... 1502 in predictor.weights.
        // Refuse an unknown graph before using the offsets.
        let graph = try Data(contentsOf: url.deletingLastPathComponent().appendingPathComponent("predictor.onnx"))
        let digest = SHA256.hash(data: graph).map { String(format: "%02x", $0) }.joined()
        guard digest == "04bb68c1b33cec77a317304e4908eca6d0adb64f06c21095722d0d5dba715204" else {
            throw Failure("Unknown Predictor graph")
        }
        let file = try FileHandle(forReadingFrom: url)
        defer { file.closeFile() }
        guard file.seekToEndOfFile() == 175308800 else { throw Failure("Unexpected Predictor weights") }
        let shapes = [(1024, 192, 96534528), (192, 3072, 97320960),
                      (1024, 192, 99680256), (192, 3072, 100466688),
                      (3072, 192, 102825984), (192, 1024, 105185280)]
        var matrices: [MPSMatrix] = []
        var operators: [MPSMatrixVectorMultiplication] = []
        for (rows, columns, offset) in shapes {
            let size = rows * columns * MemoryLayout<Float>.stride
            file.seek(toFileOffset: UInt64(offset))
            let bytes = file.readData(ofLength: size)
            guard bytes.count == size, let buffer = bytes.withUnsafeBytes({ (raw: UnsafeRawBufferPointer) in
                device.makeBuffer(bytes: raw.baseAddress!, length: size, options: .storageModeShared)
            }) else { throw Failure("Could not load FP32 matrix") }
            let desc = MPSMatrixDescriptor(rows: rows, columns: columns, rowBytes: columns * 4, dataType: .float32)
            matrices.append(MPSMatrix(buffer: buffer, descriptor: desc))
            operators.append(MPSMatrixVectorMultiplication(device: device, transpose: true,
                rows: columns, columns: rows, alpha: 1, beta: 0))
        }
        let options = MTLCompileOptions()
        options.fastMathEnabled = false
        let lib = try device.makeLibrary(source: """
            #include <metal_stdlib>
            using namespace metal;
            kernel void gate(device const float *g [[buffer(0)]], device const float *u [[buffer(1)]],
                             device float *out [[buffer(2)]], uint i [[thread_position_in_grid]]) {
                if (i < 3072) out[i] = (g[i] * (1.0f / (1.0f + exp(-g[i])))) * u[i];
            }
            """, options: options)
        guard let gate = lib.makeFunction(name: "gate") else { throw Failure("Metal gate unavailable") }
        let pipeline = try device.makeComputePipelineState(function: gate)
        let lengths = [1024, 192, 3072, 192, 3072, 3072, 192, 1024]
        let vectors = try lengths.map { length -> MPSVector in
            guard let buffer = device.makeBuffer(length: length * 4, options: .storageModeShared)
                else { throw Failure("Could not allocate Metal vectors") }
            return MPSVector(buffer: buffer, descriptor: MPSVectorDescriptor(length: length, dataType: .float32))
        }
        let storage = lengths.map { NSMutableData(length: $0 * MemoryLayout<Float>.stride)! }
        let cpu = storage.map { $0.mutableBytes.assumingMemoryBound(to: Float.self) }
        func linearCPU(_ op: Int, _ input: Int, _ output: Int) {
            let (rows, cols, _) = shapes[op]
            let w = matrices[op].data.contents().assumingMemoryBound(to: Float.self)
            cblas_sgemv(CblasRowMajor, CblasTrans, Int32(rows), Int32(cols), 1, w, Int32(cols),
                        cpu[input], 1, 0, cpu[output], 1)
        }
        func runCPU() {
            linearCPU(0, 0, 1); linearCPU(1, 1, 2)
            linearCPU(2, 0, 3); linearCPU(3, 3, 4)
            for i in 0..<3072 {
                let g = cpu[2][i]
                cpu[5][i] = (g * (1 / (1 + expf(-g)))) * cpu[4][i]
            }
            linearCPU(4, 5, 6); linearCPU(5, 6, 7)
        }
        func runGPU() -> String? {
            guard let command = queue.makeCommandBuffer() else { return "Metal command unavailable" }
            func linear(_ op: Int, _ input: Int, _ output: Int) {
                operators[op].encode(commandBuffer: command, inputMatrix: matrices[op],
                                     inputVector: vectors[input], resultVector: vectors[output])
            }
            linear(0, 0, 1); linear(1, 1, 2)
            linear(2, 0, 3); linear(3, 3, 4)
            guard let encoder = command.makeComputeCommandEncoder() else { return "Metal encoder unavailable" }
            encoder.setComputePipelineState(pipeline)
            for (slot, vector) in [2, 4, 5].enumerated() {
                encoder.setBuffer(vectors[vector].data, offset: 0, index: slot)
            }
            let width = pipeline.threadExecutionWidth
            encoder.dispatchThreadgroups(MTLSize(width: (3072 + width - 1) / width, height: 1, depth: 1),
                                         threadsPerThreadgroup: MTLSize(width: width, height: 1, depth: 1))
            encoder.endEncoding()
            linear(4, 5, 6); linear(5, 6, 7)
            command.commit()
            command.waitUntilCompleted()
            guard command.status == .completed else { return command.error?.localizedDescription ?? "Metal command failed" }
            return nil
        }
        return Block(device: device.name, gpu: { input, output in
            memcpy(vectors[0].data.contents(), input, 1024 * 4)
            if let reason = runGPU() { return reason }
            memcpy(output, vectors[7].data.contents(), 1024 * 4)
            return nil
        }, cpu: { input, output in
            withExtendedLifetime(storage) {
                cpu[0].update(from: input, count: 1024)
                runCPU()
                output.update(from: cpu[7], count: 1024)
            }
        })
    }

    private static func compare(_ url: URL, stage: (String) -> Void) -> [String: Any] {
        stage("prepare FP32 weights and Metal pipeline")
        let block: Block
        do {
            block = try makeBlock(url)
        } catch {
            return ["failure": "setup: " + error.localizedDescription]
        }
        let input = UnsafeMutablePointer<Float>.allocate(capacity: 1024)
        let cpuOutput = UnsafeMutablePointer<Float>.allocate(capacity: 1024)
        let gpuOutput = UnsafeMutablePointer<Float>.allocate(capacity: 1024)
        defer { input.deallocate(); cpuOutput.deallocate(); gpuOutput.deallocate() }
        func measureCPU() -> Double {
            let start = DispatchTime.now().uptimeNanoseconds
            block.cpu(UnsafePointer(input), cpuOutput)
            return Double(DispatchTime.now().uptimeNanoseconds - start) / 1e6
        }
        func measureGPU() -> (Double, String?) {
            let start = DispatchTime.now().uptimeNanoseconds
            let reason = block.gpu(UnsafePointer(input), gpuOutput)
            return (Double(DispatchTime.now().uptimeNanoseconds - start) / 1e6, reason)
        }
        var cpuTimes = [Double](), gpuTimes = [Double](), maxError: Float = 0
        for iteration in 0..<18 {
            for i in 0..<1024 {
                let x = sinf(Float(i + iteration * 37) * 0.173)
                input[i] = x
            }
            let a: Double, gpu: (Double, String?)
            if iteration.isMultiple(of: 2) {
                if iteration == 0 { stage("CPU warm-up") }
                a = measureCPU()
                if iteration == 0 { stage("Metal warm-up") }
                gpu = measureGPU()
            } else {
                if iteration == 1 { stage("timed CPU/Metal comparisons") }
                gpu = measureGPU()
                a = measureCPU()
            }
            if let reason = gpu.1 {
                return ["failure": "Metal iteration \(iteration): \(reason)"]
            }
            for i in 0..<1024 {
                let ref = cpuOutput[i], actual = gpuOutput[i], delta = abs(ref - actual)
                guard ref.isFinite, actual.isFinite, delta <= 1e-4 + 1e-4 * abs(ref) else {
                    return ["failure": "FP32 mismatch at iteration \(iteration), output \(i): CPU \(ref), Metal \(actual)"]
                }
                maxError = max(maxError, delta)
            }
            if iteration > 0 { cpuTimes.append(a); gpuTimes.append(gpu.0) }
        }
        return ["device": block.device, "cpuMs": cpuTimes.sorted()[cpuTimes.count / 2],
                "gpuMs": gpuTimes.sorted()[gpuTimes.count / 2], "rounds": cpuTimes.count,
                "maxAbsError": Double(maxError)]
    }
}
