// Resta Verde (macOS): tiene Teams "Disponibile" spostando il cursore di 1 pixel
// e rimettendolo subito al suo posto, ogni N secondi (default 240).
// Uso: ./resta-verde [secondi]      Ctrl+C per fermarlo.
import CoreGraphics
import Foundation

let intervallo = CommandLine.arguments.count > 1 ? (Double(CommandLine.arguments[1]) ?? 240) : 240

func sposta() {
    guard let p = CGEvent(source: nil)?.location else { return }
    for punto in [CGPoint(x: p.x + 1, y: p.y), p] {
        CGEvent(mouseEventSource: nil, mouseType: .mouseMoved,
                mouseCursorPosition: punto, mouseButton: .left)?.post(tap: .cghidEventTap)
    }
}

print("Resta Verde attivo: Teams resta verde finché questa finestra è aperta.")
print("Movimento ogni \(Int(intervallo)) secondi. Per fermarlo: Ctrl+C o chiudi la finestra.")
setvbuf(stdout, nil, _IONBF, 0)

while true {
    sposta()
    Thread.sleep(forTimeInterval: intervallo)
}
