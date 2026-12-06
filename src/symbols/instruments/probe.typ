#import "/src/symbol.typ": interface, symbol
#import "/src/deps.typ": cetz
#import "/src/symbols/protection.typ": arrowhead
#import cetz.draw: anchor, arc, circle, content, line, rect, set-style

// All geometry below follows CircuiTikZ (instruments section of pgfcircbipoles.tex)

// Meter window of the square meters: an annulus sector seen through the top of the box,
// with the index tick at 80% of its span. `centre` is the sector centre, `r1`/`r2` its radii.
#let meter-window(centre, r1, r2, start: 105deg, stop: 75deg) = {
    let (cx, cy) = centre
    let polar(a, r) = (cx + r * calc.cos(a), cy + r * calc.sin(a))
    cetz.draw.merge-path(close: true, {
        arc(polar(start, r1), start: start, stop: stop, radius: r1)
        line(polar(stop, r1), polar(stop, r2))
        arc(polar(stop, r2), start: stop, stop: start, radius: r2)
    })
    let index = start - 0.8 * (start - stop)
    line(polar(index, r1), polar(index, r1 + 0.8 * (r2 - r1)))
}

/// Square meter: a rounded box with a meter window and the measurand below it
///
/// - measurand (content): text in the box (e.g. "V", "A")
#let smeter(name, node, measurand: [], ..params) = {
    let draw(ctx, position, style) = {
        let h = 0.42
        interface((-h, -h), (h, h), io: position.len() < 2)
        set-style(stroke: style.stroke)
        rect((-h, -h), (h, h), radius: 0.25 * h, fill: white)
        meter-window((0, -1.8 * h), 2 * h, 2.5 * h)
        content((0, -0.5 * h), measurand)
    }
    symbol("round-meter", name, node, draw: draw, ..params)
}

// Shared body of the probes: a rounded box reaching further up than down, with a meter window.
// `extra` draws the probe-specific inside; it receives the half width and the box bottom.
#let probe(name, node, extra, ..params) = {
    let draw(ctx, position, style) = {
        let (hw, up, down) = (0.42, 0.56, -0.28)
        // symmetric bounds keep the in/out anchors on the wire axis
        interface((-hw, -up), (hw, up), io: position.len() < 2)
        set-style(stroke: style.stroke)
        rect((-hw, down), (hw, up), radius: 0.25 * up, fill: white)
        meter-window((0, -1.7 * up), 2.1 * up, 2.5 * up, start: 103deg, stop: 77deg)
        extra(hw, down, cetz.util.resolve-stroke(style.stroke).paint)
    }
    symbol("round-meter", name, node, draw: draw, ..params)
}

// Terminal ring radius, as CircuiTikZ `nodes width`
#let ring = 0.056

/// Current probe (Qucs style): the current passes straight through, an arrow shows its direction
#let qiprobe(name, node, ..params) = probe(name, node, (hw, down, paint) => {
    line((-hw, 0), (hw, 0))
    arrowhead((0.08, 0), 1, paint, length: 0.16, half: 0.08)
}, ..params)

/// Voltage probe (Qucs style): two terminals marked + and -, not connected inside
#let qvprobe(name, node, ..params) = probe(name, node, (hw, down, paint) => {
    let x = 0.6 * hw
    line((-hw, 0), (-x, 0))
    line((x, 0), (hw, 0))
    circle((-x + ring, 0), radius: ring)
    circle((x - ring, 0), radius: ring)
    let y = -2.5 * ring
    line((-x + ring, y - ring), (-x + ring, y + ring))
    line((-x, y), (-x + 2 * ring, y))
    line((x - 2 * ring, y), (x, y))
}, ..params)

/// Power probe (Qucs style): current through, plus voltage terminals `plus` and `minus`
/// on the bottom edge
#let qpprobe(name, node, ..params) = probe(name, node, (hw, down, paint) => {
    line((-hw, 0), (hw, 0))
    arrowhead((0.08, 0), 1, paint, length: 0.16, half: 0.08)
    for (x, pin) in ((-0.6 * hw, "plus"), (0.6 * hw, "minus")) {
        circle((x, -3 * ring), radius: ring)
        line((x, -4 * ring), (x, down))
        anchor(pin, (x, down))
    }
}, ..params)

/// Current tap: the line jumps over the tap point, a dot whose bottom is anchor `tap`
#let currtap(name, node, ..params) = {
    let draw(ctx, position, style) = {
        let h = 0.28
        let dot = 0.5 * h
        interface((-h, -h), (h, h), io: position.len() < 2)
        set-style(stroke: style.stroke)
        line((-h, 0), (-0.95 * h, 0))
        arc((-0.95 * h, 0), start: 180deg, stop: 0deg, radius: 0.95 * h)
        line((0.95 * h, 0), (h, 0))
        circle((0, 0), radius: dot, fill: cetz.util.resolve-stroke(style.stroke).paint)
        anchor("tap", (0, -dot))
    }
    symbol("round-meter", name, node, draw: draw, ..params)
}

/// Thermocouple: two different metals meeting at a junction, one leg drawn thick
#let thermocouple(name, node, ..params) = {
    let draw(ctx, position, style) = {
        let (hw, depth) = (0.14, 0.5)
        interface((-hw, -depth), (hw, depth), io: position.len() < 2)
        set-style(stroke: style.stroke)
        line((-hw, 0), (-hw, -depth / 2), (0, -depth), (hw, -depth / 2), (hw, 0))
        let s = cetz.util.resolve-stroke(style.stroke)
        line((-hw, -depth / 2), (0, -depth), stroke: (paint: s.paint, thickness: 3 * s.thickness, cap: "round"))
    }
    symbol("round-meter", name, node, draw: draw, ..params)
}
