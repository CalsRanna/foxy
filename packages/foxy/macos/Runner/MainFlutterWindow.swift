import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  private var systemFontsChannel: FlutterMethodChannel?

  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)

    RegisterGeneratedPlugins(registry: flutterViewController)
    registerSystemFontsChannel(
      binaryMessenger: flutterViewController.engine.binaryMessenger
    )

    super.awakeFromNib()
  }

  private func registerSystemFontsChannel(
    binaryMessenger: FlutterBinaryMessenger
  ) {
    let channel = FlutterMethodChannel(
      name: "foxy/system_fonts",
      binaryMessenger: binaryMessenger
    )
    channel.setMethodCallHandler { call, result in
      guard call.method == "listFontFamilies" else {
        result(FlutterMethodNotImplemented)
        return
      }
      let fontManager = NSFontManager.shared
      let fonts = fontManager.availableFontFamilies
        .filter { !$0.isEmpty && !$0.hasPrefix(".") }
        .map { family -> [String: String] in
          let localized = fontManager.localizedName(forFamily: family, face: nil)
          return [
            "family": family,
            "displayName": localized.isEmpty ? family : localized,
          ]
        }
      result(fonts)
    }
    systemFontsChannel = channel
  }
}
