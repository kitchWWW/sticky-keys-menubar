// Renders the menu bar icon at 10x as editable PNGs:
//   icon.png            – the composite the app uses (black on transparent)
//   layers/shift.png    – shift symbol alone
//   layers/arrow.png    – refresh arrow alone
// Usage: swift render_icon.swift
import AppKit

let pt = NSSize(width: 20, height: 18)
let scale: CGFloat = 10
let shift = NSImage(systemSymbolName: "shift", accessibilityDescription: nil)!
    .withSymbolConfiguration(.init(pointSize: 13, weight: .regular))!
let arrow = NSImage(systemSymbolName: "arrow.clockwise", accessibilityDescription: nil)!
    .withSymbolConfiguration(.init(pointSize: 8.5, weight: .bold))!
let shiftRect = NSRect(x: 0, y: pt.height - shift.size.height, width: shift.size.width, height: shift.size.height)
let arrowRect = NSRect(x: pt.width - arrow.size.width, y: 0, width: arrow.size.width, height: arrow.size.height)

func render(_ path: String, _ draw: () -> Void) {
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(pt.width * scale), pixelsHigh: Int(pt.height * scale),
                               bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
                               colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    rep.size = pt
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    draw()
    NSGraphicsContext.restoreGraphicsState()
    try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: path))
}

try? FileManager.default.createDirectory(atPath: "layers", withIntermediateDirectories: true)
render("layers/shift.png") { shift.draw(in: shiftRect) }
render("layers/arrow.png") { arrow.draw(in: arrowRect) }
render("icon.png") {
    shift.draw(in: shiftRect)
    // Knock out a thin gap that follows the arrow's outline (the arrow shape
    // dilated by `gap` pt), rather than a whole disc, so little of the shift is lost.
    let gap: CGFloat = 0.9
    for i in 0..<24 {
        let t = CGFloat(i) / 24 * 2 * .pi
        arrow.draw(in: arrowRect.offsetBy(dx: cos(t) * gap, dy: sin(t) * gap),
                   from: .zero, operation: .destinationOut, fraction: 1)
    }
    arrow.draw(in: arrowRect)
}
print("wrote icon.png, layers/shift.png, layers/arrow.png (\(Int(pt.width*scale))x\(Int(pt.height*scale)))")
