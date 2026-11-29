import Flutter
import UIKit
import UniformTypeIdentifiers

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "RecordFilePlugin") {
      RecordFilePlugin.register(with: registrar)
    }
  }
}

private final class RecordFilePlugin: NSObject, FlutterPlugin, UIDocumentPickerDelegate {
  private enum Mode {
    case export
    case importFile
  }

  private static let channelName = "funme/record_files"

  private var pendingResult: FlutterResult?
  private var pendingMode: Mode?
  private var tempExportUrl: URL?

  static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: channelName,
      binaryMessenger: registrar.messenger()
    )
    let instance = RecordFilePlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "exportJson":
      guard let args = call.arguments as? [String: Any],
            let fileName = args["fileName"] as? String,
            let content = args["content"] as? String else {
        result(FlutterError(code: "INVALID_ARGS", message: "Missing fileName or content", details: nil))
        return
      }
      exportJson(fileName: fileName, content: content, result: result)
    case "importJson":
      importJson(result: result)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func exportJson(fileName: String, content: String, result: @escaping FlutterResult) {
    guard pendingResult == nil else {
      result(FlutterError(code: "BUSY", message: "Another file operation is in progress", details: nil))
      return
    }
    guard let presenter = topViewController() else {
      result(FlutterError(code: "NO_VIEW_CONTROLLER", message: "Unable to present file picker", details: nil))
      return
    }

    let safeName = sanitizedFileName(fileName)
    let tempUrl = FileManager.default.temporaryDirectory.appendingPathComponent(safeName)
    do {
      if FileManager.default.fileExists(atPath: tempUrl.path) {
        try FileManager.default.removeItem(at: tempUrl)
      }
      try content.write(to: tempUrl, atomically: true, encoding: .utf8)
    } catch {
      result(FlutterError(code: "WRITE_ERROR", message: "Failed to prepare export file: \(error.localizedDescription)", details: nil))
      return
    }

    let picker: UIDocumentPickerViewController
    if #available(iOS 14.0, *) {
      picker = UIDocumentPickerViewController(forExporting: [tempUrl], asCopy: true)
    } else {
      picker = UIDocumentPickerViewController(url: tempUrl, in: .exportToService)
    }
    picker.delegate = self
    picker.modalPresentationStyle = .formSheet

    pendingResult = result
    pendingMode = .export
    tempExportUrl = tempUrl
    presenter.present(picker, animated: true)
  }

  private func importJson(result: @escaping FlutterResult) {
    guard pendingResult == nil else {
      result(FlutterError(code: "BUSY", message: "Another file operation is in progress", details: nil))
      return
    }
    guard let presenter = topViewController() else {
      result(FlutterError(code: "NO_VIEW_CONTROLLER", message: "Unable to present file picker", details: nil))
      return
    }

    let picker: UIDocumentPickerViewController
    if #available(iOS 14.0, *) {
      picker = UIDocumentPickerViewController(forOpeningContentTypes: [.json, .plainText], asCopy: true)
    } else {
      picker = UIDocumentPickerViewController(documentTypes: ["public.json", "public.plain-text"], in: .import)
    }
    picker.delegate = self
    picker.allowsMultipleSelection = false
    picker.modalPresentationStyle = .formSheet

    pendingResult = result
    pendingMode = .importFile
    presenter.present(picker, animated: true)
  }

  func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
    let mode = pendingMode
    let callback = pendingResult
    cleanupState()

    guard let callback = callback, let mode = mode else { return }
    switch mode {
    case .export:
      callback(true)
    case .importFile:
      guard let url = urls.first else {
        callback(nil)
        return
      }
      let accessed = url.startAccessingSecurityScopedResource()
      defer {
        if accessed { url.stopAccessingSecurityScopedResource() }
      }
      do {
        let data = try Data(contentsOf: url)
        guard data.count <= 10 * 1024 * 1024 else {
          callback(FlutterError(code: "FILE_TOO_LARGE", message: "JSON file exceeds 10MB limit", details: nil))
          return
        }
        guard let text = String(data: data, encoding: .utf8) else {
          callback(FlutterError(code: "ENCODING_ERROR", message: "File is not valid UTF-8 text", details: nil))
          return
        }
        callback([
          "content": text,
          "fileName": url.lastPathComponent,
        ])
      } catch {
        callback(FlutterError(code: "READ_ERROR", message: "Failed to read file: \(error.localizedDescription)", details: nil))
      }
    }
  }

  func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
    let mode = pendingMode
    let callback = pendingResult
    cleanupState()

    guard let callback = callback else { return }
    if mode == .export {
      callback(false)
    } else {
      callback(nil)
    }
  }

  private func cleanupState() {
    if let url = tempExportUrl {
      try? FileManager.default.removeItem(at: url)
    }
    tempExportUrl = nil
    pendingResult = nil
    pendingMode = nil
  }

  private func sanitizedFileName(_ raw: String) -> String {
    let trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
    let base = trimmed.isEmpty ? "funme_records.json" : (trimmed as NSString).lastPathComponent
    return base.hasSuffix(".json") ? base : "\(base).json"
  }

  private func topViewController() -> UIViewController? {
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    let activeScene = scenes.first { $0.activationState == .foregroundActive } ?? scenes.first
    let keyWindow = activeScene?.windows.first { $0.isKeyWindow } ?? activeScene?.windows.first
    var vc = keyWindow?.rootViewController
    while let presented = vc?.presentedViewController {
      vc = presented
    }
    return vc
  }
}
