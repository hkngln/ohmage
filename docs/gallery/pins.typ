// Pin map overlay for the catalog: marks every anchor of the symbol named "x" that a wire can
// attach to and writes its name next to it, pushed away from the symbol's centre.
#import "/src/deps.typ": cetz

// Anchors every element has, and named drawing parts that are not pins
#let not-pins = (
    "center", "north", "south", "east", "west", "north-east", "north-west", "south-east", "south-west",
    "start", "mid", "end",
    "symbol", "bounds", "pin-probe", "circle", "label", "bubble", "line", "shape", "polygon", "base",
    "support", "blade", "lead", "tip", "wiper",
)

// Entries built from other symbols: their children's names would show up as pins, so list the
// anchors they declare instead
#let only = (
    "darlington": ("b", "c", "e"),
    "optocoupler": ("a", "k", "c", "e"),
    "voltage-divider": ("in", "out", "gnd"),
    "rc-lowpass": ("in", "out", "gnd-in", "gnd-out"),
    "inverting-amplifier": ("in", "out"),
    "noninverting-amplifier": ("in", "out"),
    "hbridge": ("vcc", "gnd"),
    "rectifier-bridge": ("ac1", "ac2", "plus", "minus"),
)

#let pin-color = rgb("#c0392b")

// Pin names with their positions, one name per position (the shortest, so `c` wins over
// `collector` and `c1`)
#let find-pins(ctx, id) = {
    if "x" not in ctx.nodes { return () }
    let names = only.at(id, default: (ctx.nodes.at("x").anchors)(()).filter(n => n not in not-pins))
    let pins = (:)
    for n in names.sorted(key: n => (n.len(), n)) {
        let (_, p) = cetz.coordinate.resolve(ctx, "x." + n)
        let key = p.slice(0, 2).map(v => str(calc.round(v, digits: 3))).join(",")
        if key not in pins { pins.insert(key, (name: n, pos: p)) }
    }
    pins.values()
}

// Rough label box (x0, y0, x1, y1) in canvas units: 6pt monospace is about 0.13 wide per character
#let label-box(p, side, text) = {
    let (w, h) = (0.13 * text.len(), 0.22)
    let (x, y) = p
    if side == "west" { (x, y - h / 2, x + w, y + h / 2) }
    else if side == "east" { (x - w, y - h / 2, x, y + h / 2) }
    else if side == "south" { (x - w / 2, y, x + w / 2, y + h) }
    else { (x - w / 2, y - h, x + w / 2, y) }
}

#let overlaps(a, b) = a.at(0) < b.at(2) and b.at(0) < a.at(2) and a.at(1) < b.at(3) and b.at(1) < a.at(3)

#let draw-pins(id) = cetz.draw.get-ctx(ctx => {
    // Wires and other unnamed entries have no pins to show
    if "x" not in ctx.nodes { return }
    let (_, c) = cetz.coordinate.resolve(ctx, "x.center")
    let placed = ()
    for pin in find-pins(ctx, id) {
        let name = if pin.name == "default" { "node" } else { pin.name }
        let (px, py) = (pin.pos.at(0), pin.pos.at(1))
        let (dx, dy) = (px - c.at(0), py - c.at(1))
        let len = calc.sqrt(dx * dx + dy * dy)
        // A pin at the centre gets its name above it
        let (ux, uy) = if len < 1e-6 { (0, 1) } else { (dx / len, dy / len) }
        // Label side: the dominant direction away from the centre
        let side = if calc.abs(ux) >= calc.abs(uy) {
            if ux > 0 { "west" } else { "east" }
        } else {
            if uy > 0 { "south" } else { "north" }
        }
        // Push the label further out until it clears the labels already placed
        let step = 0.12
        let at = (px + step * ux, py + step * uy)
        for _ in range(8) {
            if placed.all(b => not overlaps(b, label-box(at, side, name))) { break }
            step += 0.22
            at = (px + step * ux, py + step * uy)
        }
        placed.push(label-box(at, side, name))
        cetz.draw.circle(pin.pos, radius: 0.045, fill: pin-color, stroke: none)
        // A pushed label gets a leader back to its pin
        if step > 0.12 { cetz.draw.line(pin.pos, at, stroke: 0.3pt + pin-color) }
        cetz.draw.content(at, anchor: side, text(6pt, fill: pin-color, font: "DejaVu Sans Mono", name))
    }
})
