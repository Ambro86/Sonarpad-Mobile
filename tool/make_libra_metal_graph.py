"""Build the iOS Metal Predictor graph from Sonarpad's pinned Libra model."""
import hashlib
import sys
from pathlib import Path

import onnx
from onnx import helper

source = Path(sys.argv[1])
if hashlib.sha256(source.read_bytes()).hexdigest() != "04bb68c1b33cec77a317304e4908eca6d0adb64f06c21095722d0d5dba715204":
    raise ValueError("Unsupported Predictor graph")
model = onnx.load(source, load_external_data=False)
nodes = model.graph.node
first = next(i for i, n in enumerate(nodes) if n.name == "/stack/gate/MatMul")
last = next(i for i, n in enumerate(nodes) if n.name == "/stack/down/MatMul_1")
# Metal loads these same six FP32 matrices directly from predictor.weights.
block = helper.make_node("FirstFeedForward", [nodes[first].input[0]], [nodes[last].output[0]],
                         name="LibraMetalFFN", domain="com.sonarpad.libra")
del nodes[first:last + 1]
nodes.insert(first, block)
model.opset_import.append(helper.make_opsetid("com.sonarpad.libra", 1))
used = {s for node in nodes for s in node.input}
for weight in list(model.graph.initializer):
    if weight.name not in used:
        model.graph.initializer.remove(weight)
dest = Path(__file__).resolve().parents[1] / "assets/models/libra/predictor-metal-v1.onnx"
dest.parent.mkdir(exist_ok=True, parents=True)
onnx.save(model, dest)
