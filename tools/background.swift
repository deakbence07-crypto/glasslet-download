// Draws the picture behind the two icons of the disk image. Usage: background <scale> <output.png>
import AppKit

let scale = Double(CommandLine.arguments[1])!, size = CGSize(width: 640, height: 400)
let bitmap = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(size.width * scale), pixelsHigh: Int(size.height * scale), bitsPerSample: 8,
                              samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
bitmap.size = size
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)
// A middle grey: the Finder writes the names in black or in white, and both have to be readable.
NSGradient(starting: NSColor(white: 0.56, alpha: 1), ending: NSColor(white: 0.46, alpha: 1))!.draw(in: CGRect(origin: .zero, size: size), angle: -90)
func write(_ text: String, _ font: NSFont, _ color: NSColor, top: CGFloat) {
    let line = NSAttributedString(string: text, attributes: [.font: font, .foregroundColor: color]), width = line.size()
    line.draw(at: CGPoint(x: (size.width - width.width) / 2, y: size.height - top - width.height))
}
write("Drag Glasslet into Applications", .systemFont(ofSize: 22, weight: .bold), .white, top: 42)
write("Then open it from there.", .systemFont(ofSize: 13, weight: .medium), NSColor(white: 1, alpha: 0.85), top: 74)
let arrow = NSBezierPath(), middle = CGPoint(x: size.width / 2, y: size.height - 210)
arrow.move(to: CGPoint(x: middle.x - 34, y: middle.y)); arrow.line(to: CGPoint(x: middle.x + 34, y: middle.y))
arrow.move(to: CGPoint(x: middle.x + 16, y: middle.y + 18)); arrow.line(to: CGPoint(x: middle.x + 34, y: middle.y)); arrow.line(to: CGPoint(x: middle.x + 16, y: middle.y - 18))
(arrow.lineWidth, arrow.lineCapStyle, arrow.lineJoinStyle) = (6, .round, .round)
NSColor(white: 1, alpha: 0.9).setStroke()
arrow.stroke()
try! bitmap.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[2]))
