import Cocoa
import FlutterMacOS
import window_manager

class MainFlutterWindow: NSWindow {
  private var systemFontsChannel: FlutterMethodChannel?

  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: false)

    RegisterGeneratedPlugins(registry: flutterViewController)
    registerSystemFontsChannel(
      binaryMessenger: flutterViewController.engine.binaryMessenger
    )

    super.awakeFromNib()
  }

  override public func order(
    _ place: NSWindow.OrderingMode,
    relativeTo otherWin: Int
  ) {
    super.order(place, relativeTo: otherWin)
    hiddenWindowAtLaunch()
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
