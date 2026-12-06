#import "/src/symbol.typ": interface, symbol
#import "/src/deps.typ": cetz
#import "/src/mini.typ": center-mark
#import cetz.draw: anchor, circle, hide, line, set-style

/// Unijunction transistor (IEEE 315 8.6.8): a base bar with leads at both ends and a slanted emitter
///
/// - name (str): symbol unique identifier
/// - node (coordinate): symbol position coordinates
/// - base ('n' | 'p'): base type; the emitter arrow points into an N base and out of a P base
/// - envelope (bool): displays a circle envelope around the symbol
/// -> content
#let ujt(name, node, base: "n", envelope: false, ..params) = {
    assert(base in ("n", "p"), message: "base must be 'n' or 'p'")
    assert(params.pos().len() == 0, message: "ujt supports only one node")

    let draw(ctx, position, style) = {
        let r = style.radius
        let half = style.base-height / 2
        interface((-r, -r), (r, r))
        set-style(stroke: style.stroke)

        if envelope { circle((0, 0), radius: r, fill: style.fill) } else { hide(circle((0, 0), radius: r)) }

        // Base bar, with B2 leaving its top end and B1 its bottom end
        line((0, half), (0, -half))
        line((0, half * 0.8), (r * 0.6, half * 0.8), (r * 0.6, r))
        line((0, -half * 0.8), (r * 0.6, -half * 0.8), (r * 0.6, -r))
        anchor("b2", (r * 0.6, r))
        anchor("b1", (r * 0.6, -r))

        // Emitter enters the bar at a slant, below its middle
        let entry = (0, -half * 0.3)
        anchor("e", (-r, -half * 0.3 - r * 0.45))
        line("e", entry, mark: center-mark(
            symbol: if base == "n" { ">" } else { "<" },
            stroke: 0pt,
            fill: cetz.util.resolve-stroke(style.stroke).paint,
        ))
    }

    symbol("bjt", name, node, draw: draw, ..params)
}
