import Flutter
import UIKit
import MediaPlayer
#if !SONARPAD_NO_MEDIA || SONARPAD_AUDIO_CATALOGS
import ShazamKit
#endif
import AVKit
import AVFoundation
import PhotosUI
import MobileCoreServices

#if !SONARPAD_NO_MEDIA || SONARPAD_AUDIO_CATALOGS
@available(iOS 15.0, *)
private final class RadioSongMatcher: NSObject, FlutterPlugin, SHSessionDelegate {
  private var session: SHSession?
  private var reply: FlutterResult?

  static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "sonarpad/radio_song", binaryMessenger: registrar.messenger())
    registrar.addMethodCallDelegate(RadioSongMatcher(), channel: channel)
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard call.method == "match", let path = call.arguments as? String else {
      result(FlutterMethodNotImplemented)
      return
    }
    guard session == nil else {
      result(FlutterError(code: "busy", message: nil, details: nil))
      return
    }
    do {
      let audio = try AVAudioFile(forReading: URL(fileURLWithPath: path))
      guard audio.length > 0, audio.length <= 16000 * 12,
            let buffer = AVAudioPCMBuffer(pcmFormat: audio.processingFormat, frameCapacity: AVAudioFrameCount(audio.length)) else {
        result(FlutterError(code: "invalid_sample", message: nil, details: nil))
        return
      }
      try audio.read(into: buffer)
      let generator = SHSignatureGenerator()
      try generator.append(buffer, at: nil)
      let current = SHSession()
      session = current
      reply = result
      current.delegate = self
      current.match(generator.signature())
      DispatchQueue.main.asyncAfter(deadline: .now() + 15) { [weak self, weak current] in
        if let current = current {
          self?.finish(current, FlutterError(code: "match_timeout", message: nil, details: nil))
        }
      }
    } catch {
      result(FlutterError(code: "invalid_sample", message: error.localizedDescription, details: nil))
    }
  }

  private func finish(_ current: SHSession, _ value: Any?) {
    guard session === current else { return }
    let callback = reply
    reply = nil
    session = nil
    callback?(value)
  }

  func session(_ session: SHSession, didFind match: SHMatch) {
    let item = match.mediaItems.first
    let song = item.map { ["title": $0.title ?? "", "artist": $0.artist ?? ""] }
    DispatchQueue.main.async { self.finish(session, song) }
  }

  func session(_ session: SHSession, didNotFindMatchFor signature: SHSignature, error: Error?) {
    DispatchQueue.main.async {
      guard let error = error else {
        self.finish(session, nil)
        return
      }
      let native = error as NSError
      var details = ["native": "\(native.domain)/\(native.code)"]
      if let cause = native.userInfo[NSUnderlyingErrorKey] as? NSError {
        details["cause"] = "\(cause.domain)/\(cause.code)"
      }
      self.finish(session, FlutterError(code: "catalog_error", message: native.localizedDescription, details: details))
    }
  }
}

#endif

#if !SONARPAD_NO_MEDIA
private class AirPlayPicker: NSObject, FlutterPlatformView {
  private let picker: AVRoutePickerView
  init(frame: CGRect) {
    picker = AVRoutePickerView(frame: frame)
    super.init()
  }
  func view() -> UIView { picker }
}

private class AirPlayPickerFactory: NSObject, FlutterPlatformViewFactory {
  func create(withFrame frame: CGRect, viewIdentifier viewId: Int64, arguments args: Any?) -> FlutterPlatformView {
    AirPlayPicker(frame: frame)
  }
}

#endif
// Read-only, short-lived focus trace. Never exports labels, values or identifiers.
class SonarpadTravelFocusPlugin: NSObject, FlutterPlugin {
  private var observer: NSObjectProtocol?
  private var lastPoll = Date.distantPast
  private var events: [[String: Any]] = []
  private var sequence = 0

  static func register(with registrar: FlutterPluginRegistrar) {
    let instance = SonarpadTravelFocusPlugin()
    let channel = FlutterMethodChannel(name: "sonarpad/travel_focus", binaryMessenger: registrar.messenger())
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  private func describe(_ element: Any?) -> [String: Any] {
    guard let object = element as? NSObject else { return ["present": false] }
    let label = (object.accessibilityLabel ?? "").lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
    // Only fixed categories leave native code; no arbitrary label fragments.
    let category: String
    if label.range(of: #"\brev[\s-]*points\b"#, options: .regularExpression) != nil { category = "revpoints" }
    else if label == "paypal" { category = "paypal" }
    else if label == "revolut pay" { category = "revolut-pay" }
    else { category = "other" }
    let rect = object.accessibilityFrame
    var result: [String: Any] = ["present": true, "category": category,
      "button": object.accessibilityTraits.contains(.button),
      "link": object.accessibilityTraits.contains(.link),
      "selected": object.accessibilityTraits.contains(.selected),
      "isView": element is UIView, "isAccessibilityElement": element is UIAccessibilityElement]
    if !rect.isNull && !rect.isInfinite && rect.origin.x.isFinite && rect.origin.y.isFinite && rect.width.isFinite && rect.height.isFinite {
      result["frame"] = [rect.origin.x, rect.origin.y, rect.width, rect.height].map { Double($0.rounded()) }
    }
    return result
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    if call.method == "stop" {
      if let observer = observer { NotificationCenter.default.removeObserver(observer) }
      observer = nil
      events.removeAll()
      lastPoll = .distantPast
      result(nil)
      return
    }
    guard call.method == "snapshot" else { result(FlutterMethodNotImplemented); return }
    lastPoll = Date()
    if observer == nil {
      observer = NotificationCenter.default.addObserver(forName: UIAccessibility.elementFocusedNotification, object: nil, queue: .main) { [weak self] notification in
        guard let self = self, Date().timeIntervalSince(self.lastPoll) < 6 else { return }
        self.sequence += 1
        var event = self.describe(notification.userInfo?[UIAccessibility.focusedElementUserInfoKey])
        event["sequence"] = self.sequence
        event["timeMs"] = Date().timeIntervalSince1970 * 1000
        self.events.append(event)
        self.events = Array(self.events.suffix(40))
      }
    }
    let output: [String: Any] = ["voiceOver": UIAccessibility.isVoiceOverRunning,
      "focused": describe(UIAccessibility.focusedElement(using: .notificationVoiceOver)), "events": events]
    events.removeAll()
    result(output)
  }

  deinit { if let observer = observer { NotificationCenter.default.removeObserver(observer) } }
}

#if !SONARPAD_NO_MEDIA || SONARPAD_PODCASTS_AND_CREATION
// The recorder owns the playAndRecord session while the backing track plays.
final class SonarpadPodcastMonitor: NSObject, FlutterPlugin {
  private var player: AVAudioPlayer?

  static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "sonarpad/podcast_monitor", binaryMessenger: registrar.messenger())
    registrar.addMethodCallDelegate(SonarpadPodcastMonitor(), channel: channel)
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "prepare":
      guard let args = call.arguments as? [String: Any], let path = args["path"] as? String,
            let volume = args["volume"] as? NSNumber else {
        result(FlutterError(code: "arguments", message: "Missing backing track or volume", details: nil))
        return
      }
      player?.stop()
      player = nil
      do {
        let track = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: path))
        track.numberOfLoops = -1
        track.volume = volume.floatValue
        player = track
        result(nil)
      } catch {
        result(FlutterError(code: "format", message: error.localizedDescription, details: nil))
      }
    case "play":
      guard player?.play() == true else {
        result(FlutterError(code: "playback", message: "Could not play backing track", details: nil))
        return
      }
      result(nil)
    case "pause":
      player?.pause()
      result(nil)
    case "stop":
      player?.stop()
      player = nil
      result(nil)
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}

#endif
class SonarpadTTSPlugin: NSObject, FlutterPlugin, FlutterStreamHandler {
  private var eventSink: FlutterEventSink?

  static func register(with registrar: FlutterPluginRegistrar) {
    let instance = SonarpadTTSPlugin()
    
    let commandsChannel = FlutterMethodChannel(name: "sonarpad/tts_commands", binaryMessenger: registrar.messenger())
    registrar.addMethodCallDelegate(instance, channel: commandsChannel)
    
    let eventsChannel = FlutterEventChannel(name: "sonarpad/tts_events", binaryMessenger: registrar.messenger())
    eventsChannel.setStreamHandler(instance)
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    if call.method == "setupMagicTap" {
      setupMagicTap(title: call.arguments as? String ?? "Lettura Documento")
      result(nil)
    } else if call.method == "setMagicTapPlaying" {
      setMagicTapPlaying(call.arguments as? Bool ?? false)
      result(nil)
    } else if call.method == "clearMagicTap" {
      clearMagicTap()
      result(nil)
    } else {
      result(FlutterMethodNotImplemented)
    }
  }

  private func setupMagicTap(title: String) {
    do {
      try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [])
      try AVAudioSession.sharedInstance().setActive(true)
    } catch {
      print("Failed to set audio session category.")
    }

    let commandCenter = MPRemoteCommandCenter.shared()
    commandCenter.togglePlayPauseCommand.removeTarget(self, action: #selector(handleTogglePlayPause))
    commandCenter.playCommand.removeTarget(self, action: #selector(handleTogglePlayPause))
    commandCenter.pauseCommand.removeTarget(self, action: #selector(handleTogglePlayPause))

    commandCenter.togglePlayPauseCommand.isEnabled = true
    commandCenter.togglePlayPauseCommand.addTarget(self, action: #selector(handleTogglePlayPause))

    commandCenter.playCommand.isEnabled = true
    commandCenter.playCommand.addTarget(self, action: #selector(handleTogglePlayPause))

    commandCenter.pauseCommand.isEnabled = true
    commandCenter.pauseCommand.addTarget(self, action: #selector(handleTogglePlayPause))

    var nowPlayingInfo = [String : Any]()
    nowPlayingInfo[MPMediaItemPropertyTitle] = title
    nowPlayingInfo[MPNowPlayingInfoPropertyPlaybackRate] = 1.0
    MPNowPlayingInfoCenter.default().nowPlayingInfo = nowPlayingInfo
  }

  private func setMagicTapPlaying(_ isPlaying: Bool) {
    var nowPlayingInfo = MPNowPlayingInfoCenter.default().nowPlayingInfo ?? [:]
    nowPlayingInfo[MPNowPlayingInfoPropertyPlaybackRate] = isPlaying ? 1.0 : 0.0
    MPNowPlayingInfoCenter.default().nowPlayingInfo = nowPlayingInfo
  }

  private func clearMagicTap() {
    let commandCenter = MPRemoteCommandCenter.shared()
    commandCenter.togglePlayPauseCommand.removeTarget(self, action: #selector(handleTogglePlayPause))
    commandCenter.playCommand.removeTarget(self, action: #selector(handleTogglePlayPause))
    commandCenter.pauseCommand.removeTarget(self, action: #selector(handleTogglePlayPause))
    MPNowPlayingInfoCenter.default().nowPlayingInfo = nil
  }

  @objc private func handleTogglePlayPause(event: MPRemoteCommandEvent) -> MPRemoteCommandHandlerStatus {
    self.eventSink?("toggle")
    return .success
  }

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    self.eventSink = events
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    self.eventSink = nil
    return nil
  }
}

class SonarpadSharedMediaPlugin: NSObject, FlutterPlugin, FlutterStreamHandler {
  static let shared = SonarpadSharedMediaPlugin()

  private var eventSink: FlutterEventSink?
  private var pendingItems: [Any] = []

  static func register(with registrar: FlutterPluginRegistrar) {
    let instance = SonarpadSharedMediaPlugin.shared

    let methodChannel = FlutterMethodChannel(
      name: "sonarpad/shared_media",
      binaryMessenger: registrar.messenger()
    )
    registrar.addMethodCallDelegate(instance, channel: methodChannel)

    let eventChannel = FlutterEventChannel(
      name: "sonarpad/shared_media_events",
      binaryMessenger: registrar.messenger()
    )
    eventChannel.setStreamHandler(instance)
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    if call.method == "getInitialSharedFile" {
      result(pendingItems.isEmpty ? nil : pendingItems.removeFirst())
    } else {
      result(FlutterMethodNotImplemented)
    }
  }

  func handleSharedUrl(_ url: URL) {
    // Acquire the provider's permission while iOS is delivering the URL.
    let didAccess = url.startAccessingSecurityScopedResource()
    DispatchQueue.global(qos: .userInitiated).async {
      defer { if didAccess { url.stopAccessingSecurityScopedResource() } }
      do {
        let path = try self.copySharedFile(url)
        DispatchQueue.main.async { self.deliver(path) }
      } catch {
        let code = (error as NSError).code
        DispatchQueue.main.async {
          self.deliver(FlutterError(code: "shared_file_copy", message: nil, details: code))
        }
      }
    }
  }

  private func deliver(_ item: Any) {
    if let eventSink = eventSink {
      eventSink(item)
    } else {
      pendingItems.append(item)
    }
  }

  private func copySharedFile(_ url: URL) throws -> String {
    let fileManager = FileManager.default
    let cacheDir = try fileManager.url(
      for: .cachesDirectory,
      in: .userDomainMask,
      appropriateFor: nil,
      create: true
    )
    let targetDir = cacheDir.appendingPathComponent("shared_media", isDirectory: true)
    try fileManager.createDirectory(at: targetDir, withIntermediateDirectories: true)

    let originalName = url.lastPathComponent.isEmpty ? "shared_media" : url.lastPathComponent
    let safeName = originalName.replacingOccurrences(of: "/", with: "_")
    let target = targetDir.appendingPathComponent("\(UUID().uuidString)_\(safeName)")

    // File providers may need to download the document before it can be read.
    var coordinationError: NSError?
    var copyError: Error?
    NSFileCoordinator(filePresenter: nil).coordinate(
      readingItemAt: url, options: [], error: &coordinationError
    ) { source in
      do { try fileManager.copyItem(at: source, to: target) }
      catch { copyError = error }
    }
    if let error = coordinationError { throw error }
    if let error = copyError { throw error }
    return target.path
  }

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    self.eventSink = events
    for item in pendingItems { events(item) }
    pendingItems.removeAll()
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    self.eventSink = nil
    return nil
  }
}


@available(iOS 14.0, *)
class SonarpadPhotoLibraryImportPlugin: NSObject, FlutterPlugin, PHPickerViewControllerDelegate {
  private var pendingResult: FlutterResult?

  static func register(with registrar: FlutterPluginRegistrar) {
    let instance = SonarpadPhotoLibraryImportPlugin()
    let channel = FlutterMethodChannel(
      name: "sonarpad/photo_library_import",
      binaryMessenger: registrar.messenger()
    )
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard call.method == "pickVideos" else {
      result(FlutterMethodNotImplemented)
      return
    }
    guard pendingResult == nil else {
      result(FlutterError(code: "picker_busy", message: "Photo picker already open", details: nil))
      return
    }
    guard let presenter = Self.topViewController() else {
      result(FlutterError(code: "no_presenter", message: "Unable to present Photos picker", details: nil))
      return
    }

    pendingResult = result
    let arguments = call.arguments as? [String: Any]
    let allowMultiple = arguments?["allowMultiple"] as? Bool ?? true
    var configuration = PHPickerConfiguration(photoLibrary: .shared())
    configuration.filter = .videos
    configuration.selectionLimit = allowMultiple ? 0 : 1
    configuration.preferredAssetRepresentationMode = .current
    let picker = PHPickerViewController(configuration: configuration)
    picker.delegate = self
    presenter.present(picker, animated: true)
  }

  func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
    picker.dismiss(animated: true)
    guard let callback = pendingResult else { return }
    pendingResult = nil
    if results.isEmpty {
      callback([])
      return
    }

    let group = DispatchGroup()
    let lock = NSLock()
    let importSession = UUID().uuidString
    var paths: [String] = []
    var firstError: Error?

    for item in results {
      let provider = item.itemProvider
      let typeIdentifier = kUTTypeMovie as String
      guard provider.hasItemConformingToTypeIdentifier(typeIdentifier) else { continue }
      group.enter()
      provider.loadFileRepresentation(forTypeIdentifier: typeIdentifier) { url, error in
        defer { group.leave() }
        if let error = error {
          lock.lock(); if firstError == nil { firstError = error }; lock.unlock()
          return
        }
        guard let url = url else { return }
        do {
          let fileManager = FileManager.default
          let targetDir = fileManager.temporaryDirectory
            .appendingPathComponent("sonarpad_photo_import", isDirectory: true)
            .appendingPathComponent(importSession, isDirectory: true)
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
          try fileManager.createDirectory(at: targetDir, withIntermediateDirectories: true)
          let ext = url.pathExtension.isEmpty ? "mov" : url.pathExtension
          let suggestedName = provider.suggestedName?.trimmingCharacters(in: .whitespacesAndNewlines)
          let rawBase = (suggestedName?.isEmpty == false ? suggestedName! : "video")
          let base = URL(fileURLWithPath: rawBase).deletingPathExtension().lastPathComponent
            .replacingOccurrences(of: "/", with: "_")
          let target = targetDir.appendingPathComponent("\(base).\(ext)")
          try fileManager.copyItem(at: url, to: target)
          lock.lock(); paths.append(target.path); lock.unlock()
        } catch {
          lock.lock(); if firstError == nil { firstError = error }; lock.unlock()
        }
      }
    }

    group.notify(queue: .main) {
      if !paths.isEmpty {
        callback(paths)
      } else if let error = firstError {
        callback(FlutterError(code: "photo_import_failed", message: error.localizedDescription, details: nil))
      } else {
        callback([])
      }
    }
  }

  private static func topViewController(base: UIViewController? = nil) -> UIViewController? {
    let root: UIViewController?
    if let base = base {
      root = base
    } else {
      root = UIApplication.shared.connectedScenes
        .compactMap { $0 as? UIWindowScene }
        .flatMap { $0.windows }
        .first(where: { $0.isKeyWindow })?.rootViewController
    }
    if let navigation = root as? UINavigationController {
      return topViewController(base: navigation.visibleViewController)
    }
    if let tab = root as? UITabBarController {
      return topViewController(base: tab.selectedViewController)
    }
    if let presented = root?.presentedViewController {
      return topViewController(base: presented)
    }
    return root
  }
}

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    SonarpadDropboxAuth.setup()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  override func application(
    _ app: UIApplication,
    open url: URL,
    options: [UIApplication.OpenURLOptionsKey : Any] = [:]
  ) -> Bool {
    if SonarpadDropboxAuth.shared.handleRedirect(url) { return true }
    if url.isFileURL {
      SonarpadSharedMediaPlugin.shared.handleSharedUrl(url)
      return true
    }
    return super.application(app, open: url, options: options)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
#if !SONARPAD_NO_MEDIA
    engineBridge.pluginRegistry.registrar(forPlugin: "SonarpadAirPlay")?.register(AirPlayPickerFactory(), withId: "sonarpad/airplay")
#endif
#if !SONARPAD_NO_MEDIA || SONARPAD_AUDIO_CATALOGS
    if #available(iOS 15.0, *), let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "RadioSongMatcher") {
      RadioSongMatcher.register(with: registrar)
    }
#endif
    SonarpadDropboxAuth.register(with: engineBridge.pluginRegistry.registrar(forPlugin: "SonarpadDropboxAuth")!)
    SonarpadTravelFocusPlugin.register(with: engineBridge.pluginRegistry.registrar(forPlugin: "SonarpadTravelFocusPlugin")!)
    SonarpadTTSPlugin.register(with: engineBridge.pluginRegistry.registrar(forPlugin: "SonarpadTTSPlugin")!)
#if !SONARPAD_NO_MEDIA || SONARPAD_PODCASTS_AND_CREATION
    SonarpadPodcastMonitor.register(with: engineBridge.pluginRegistry.registrar(forPlugin: "SonarpadPodcastMonitor")!)
#endif
#if !SONARPAD_NO_MEDIA || SONARPAD_ITALIAN_STREAMING
    SonarpadRaiPlayerPlugin.register(with: engineBridge.pluginRegistry.registrar(forPlugin: "SonarpadRaiPlayerPlugin")!)
#endif
    SonarpadSharedMediaPlugin.register(with: engineBridge.pluginRegistry.registrar(forPlugin: "SonarpadSharedMediaPlugin")!)
    if #available(iOS 14.0, *) {
      SonarpadCloudFilePicker.register(with: engineBridge.pluginRegistry.registrar(forPlugin: "SonarpadCloudFilePicker")!)
    }
    if #available(iOS 14.0, *) {
      SonarpadPhotoLibraryImportPlugin.register(with: engineBridge.pluginRegistry.registrar(forPlugin: "SonarpadPhotoLibraryImportPlugin")!)
    }
    engineBridge.pluginRegistry.registerSonarpadNativeAccessibleViews()
  }
}
