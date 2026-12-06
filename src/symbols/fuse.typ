#import "/src/symbol.typ": interface, symbol
#import "/src/deps.typ": cetz
#import "/src/symbols/wire.typ": wire
#import cetz.draw: anchor, circle, floating, line, rect, set-style

/// Fuse symbol to use inside a circuit
///
/// - name (str): symbole unique identifier
/// - node (coordinate): symbol position coordinates
/// - asymmetric (bool): displays a filled rectangle inside
/// -> content
#let fuse(name, node, asymmetric: false, ..params) = {
    assert(type(asymmetric) == bool, message: "asymmetric must be of type bool")

    // Drawing function
    let draw(ctx, position, style) = {
        interface((-style.width / 2, -style.height / 2), (style.width / 2, style.height / 2), io: position.len() < 2)

        rect((-style.width / 2, -style.height / 2), (style.width / 2, style.height / 2), stroke: style.stroke, fill: style.fill)
        wire((-style.width / 2, 0), (style.width / 2, 0))

        if (asymmetric) {
            rect((-style.width / 2, -style.height / 2), (-style.width / 2 + float(style.asymmetry * style.width), style.height / 2), stroke: none, fill: style.stroke.paint)
        }
    }

    // Constructor call
    symbol("fuse", name, node, draw: draw, ..params)
}

#let afuse(name, node, ..params) = fuse(name, node, ..params, asymmetric: true)

/// Wiggly fuse (ANSI/IEEE style): an S-shaped wire between two open terminals (CircuiTikZ `wfuse`)
#let wfuse(name, node, ..params) = {
    let draw(ctx, position, style) = {
        let hw = style.width / 2
        let r = hw / 2
        interface((-hw, -r), (hw, r), io: position.len() < 2)
        cetz.draw.arc((-hw, 0), start: 180deg, stop: 0deg, radius: r, stroke: style.stroke)
        cetz.draw.arc((0, 0), start: 180deg, stop: 360deg, radius: r, stroke: style.stroke)
        for x in (-hw, hw) { circle((x, 0), radius: 0.05, fill: white, stroke: style.stroke) }
    }
    symbol("fuse", name, node, draw: draw, ..params)
}
