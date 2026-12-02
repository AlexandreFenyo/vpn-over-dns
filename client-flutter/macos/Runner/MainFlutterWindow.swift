import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    self.contentViewController = flutterViewController
    // the layout of the design: 400 px column on the left, tabs on the right
    let size = NSSize(width: 1440, height: 920)
    if let screen = NSScreen.main?.visibleFrame {
      let w = min(size.width, screen.width), h = min(size.height, screen.height)
      self.setFrame(NSRect(x: screen.midX - w / 2, y: screen.midY - h / 2, width: w, height: h), display: true)
    }
    self.minSize = NSSize(width: 1180, height: 760)
    self.title = "VPN-over-DNS"

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
