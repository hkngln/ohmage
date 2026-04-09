#import "/src/deps.typ": cetz
#import "/src/utils.typ": zigzag
#import cetz.draw: anchor, circle, content, group, hide, line, mark, set-style
#import cetz.styles: merge

// Save native function
#let typst-ratio = ratio

/// Electrical wire symbol to use on a canvas
///
/// - bits (int): number of bit marks
/// - shape (str): wire routing style
/// - ratio (ratio): position of wire segments
/// - axis (str): axis of the shape
/// - i (str | dict): current decoration
/// - name (str): symbol identifier
/// -> content
#let wire(bits: 0, shape: "direct", ratio: 50%, axis: "x", i: none, name: none, ..params) = {
    assert(type(bits) == int, message: "bits must be an int")
    assert(params.pos().len() >= 2, message: "wires need at least two nodes")
    assert(type(ratio) in (typst-ratio, int, float, length), message: "ratio must be a ratio, a number or a length")
    assert(shape in ("direct", "zigzag", "dodge"), message: "shape must be 'direct', 'zigzag' or 'dodge'")

    group(name: name, ctx => {
        let style = cetz.styles.resolve(ctx.style.zap, root: "wire")
        let (ctx, ..nodes) = cetz.coordinate.resolve(ctx, ..params.pos())
        cetz.draw.set-style(stroke: style.stroke)

        // Drawing the wire using the shape parameter
        anchor("in", nodes.first())
        anchor("out", nodes.last())
        for (index, node) in nodes.enumerate() { anchor("p" + str(index), node) }
        if shape == "direct" {
            line(..nodes, name: "line")
        } else if shape == "zigzag" {
            if nodes.len() < 2 { return }
            zigzag(ctx, nodes, name: "line")
        }

        // Multi-bits wiring by displaying a slash with a number
        for i in range(bits) {
            let delta = i * 0.4
            line((rel: (0, -0.2), to: "line.50%"), (rel: (0, 0.2), to: "line.50%"))
        }

        // Current decoration
        if i != none {
            let style = cetz.styles.resolve(ctx.style.zap, root: "decoration")
            let dec = merge(ctx.style.zap.current.wire, if type(i) == dictionary { i } else { (content: i) })
            mark(
                (name: "line", anchor: dec.position),
                (name: "line", anchor: dec.position + if type(dec.position) == ra { 1% } else { 0.1 }),
                symbol: dec.symbol,
                reverse: dec.invert,
                anchor: "center",
                fill: cetz.util.resolve-stroke(dec.stroke).paint,
                stroke: 0pt,
                scale: dec.scale * ctx.style.zap.decoration.scale,
            )
            content(
                (name: "line", anchor: dec.position),
                anchor: opposite-anchor(dec.anchor),
                dec.content,
                padding: dec.distance,
            )
        }
    })
}


#let zwire(..params) = wire(shape: "zigzag", ..params)
#let swire(..params) = wire(shape: "zigzag", ratio: 100%, ..params)
