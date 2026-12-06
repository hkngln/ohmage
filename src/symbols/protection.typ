#import "/src/symbol.typ": interface, symbol
#import "/src/deps.typ": cetz
#import cetz.draw: circle, line, rect, set-style

// Filled arrowhead with its tip at `tip`, pointing along `dir` (1: right, -1: left)
#let arrowhead(tip, dir, paint, length: 0.15, half: 0.07) = {
    let (x, y) = tip
    line((x, y), (x - dir * length, y + half), (x - dir * length, y - half), close: true, fill: paint, stroke: none)
}

/// Spark gap: two arrowheads pointing at each other across a small gap (CircuiTikZ geometry)
///
/// - name (str): symbol unique identifier
/// - node (coordinate): symbol position coordinates
/// - enclosed (bool): draw the gap inside a circle
/// - dot (bool): add the gas-filled dot under the gap
/// -> content
#let sparkgap(name, node, enclosed: false, dot: false, ..params) = {
    let draw(ctx, position, style) = {
        let (hw, gap) = (0.42, 0.03)
        interface((-hw, -hw), (hw, hw), io: position.len() < 2)
        set-style(stroke: style.stroke)
        let paint = cetz.util.resolve-stroke(style.stroke).paint
        if enclosed { circle((0, 0), radius: hw, fill: style.fill) }
        line((-hw, 0), (-gap - 0.1, 0))
        line((hw, 0), (gap + 0.1, 0))
        arrowhead((-gap, 0), 1, paint)
        arrowhead((gap, 0), -1, paint)
        if dot { circle((-0.1, -0.19), radius: 0.04, fill: paint, stroke: none) }
    }
    symbol("fuse", name, node, draw: draw, ..params)
}

/// Gas-filled surge arrester: IEC draws a box with an arrow entering from `in`, IEEE a
/// circle holding two arrows that face each other and the gas dot (CircuiTikZ geometry)
#let surgearrester(name, node, ..params) = {
    let draw(ctx, position, style) = {
        set-style(stroke: style.stroke)
        let paint = cetz.util.resolve-stroke(style.stroke).paint
        if style.variant == "iec" {
            let (hw, hh) = (0.56, 0.21)
            interface((-hw, -hh), (hw, hh), io: position.len() < 2)
            rect((-hw, -hh), (hw, hh), fill: style.fill)
            line((-hw, 0), (-0.3 * hw - 0.1, 0))
            arrowhead((-0.3 * hw, 0), 1, paint)
        } else {
            let r = 0.42
            interface((-r, -r), (r, r), io: position.len() < 2)
            circle((0, 0), radius: 0.9 * r, fill: style.fill)
            let tip = 0.15 * r
            line((-r, 0), (-tip - 0.1, 0))
            line((r, 0), (tip + 0.1, 0))
            arrowhead((-tip, 0), 1, paint)
            arrowhead((tip, 0), -1, paint)
            circle((-0.25 * r, -0.45 * r), radius: 0.1 * r, fill: paint, stroke: none)
        }
    }
    symbol("fuse", name, node, draw: draw, ..params)
}
