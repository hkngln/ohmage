#import "/src/symbol.typ": interface, symbol
#import "/src/deps.typ": cetz
#import "/src/mini.typ": ac-sign
#import cetz.draw: anchor, circle, content, line, mark, polygon, rect

/// Round meter showing `measurand`; `arrow: true` crosses it with a diagonal arrow that
/// leaves the middle free for the text (CircuiTikZ `rmeterwa`)
#let round-meter(name, node, measurand: str, arrow: false, ..params) = {
    // Drawing function
    let draw(ctx, position, style) = {
        let r = style.radius
        // the arrow reaches 1.2r above and below; bounds stay symmetric so the leads stay level
        let reach = if arrow { 1.25 * r } else { r }
        interface((-r, -reach), (r, reach), io: position.len() < 2)
        circle((0, 0), radius: r, fill: white, ..style)
        content((0, 0), measurand)
        if arrow {
            // From (-0.8r, -1.2r) to (0.8r, 1.2r), broken where it would cross the text
            let (ux, uy) = (0.8 / calc.sqrt(2.08), 1.2 / calc.sqrt(2.08))
            line((-0.8 * r, -1.2 * r), (-0.6 * r * ux, -0.6 * r * uy), stroke: style.stroke)
            line((0.6 * r * ux, 0.6 * r * uy), (0.8 * r, 1.2 * r), stroke: style.stroke, mark: (end: "stealth", fill: cetz.util.resolve-stroke(style.stroke).paint, scale: 0.8))
        }
    }

    // Constructor call
    symbol("round-meter", name, node, draw: draw, ..params)
}

#let voltmeter(name, node, ..params) = round-meter(name, node, measurand: "V", ..params)
#let ammeter(name, node, ..params) = round-meter(name, node, measurand: "A", ..params)
#let ohmmeter(name, node, ..params) = round-meter(name, node, measurand: $Omega$, ..params)
#let wattmeter(name, node, ..params) = round-meter(name, node, measurand: "W", ..params)
