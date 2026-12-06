#import "/src/deps.typ": cetz
#import "/src/symbols/diode.typ": diode
#import "/src/symbols/transistors/bjt.typ": bjt
#import cetz.draw: anchor, group, line, rect, set-origin

/// Optocoupler (IEEE 315 8.10.2): an LED and a phototransistor in one package, coupled by light
///
/// Anchors: `a` and `k` for the LED anode and cathode, `c` and `e` for the transistor.
///
/// - name (str): symbol unique identifier
/// - node (coordinate): position of the package centre
/// -> content
#let optocoupler(name, node, ..params) = group(name: name, ctx => {
    set-origin(node)
    // The dashed package outline also reserves the canvas space the nested symbols don't claim
    rect((-1.25, -1), (1.25, 1), stroke: (dash: "dashed", thickness: 0.4pt))
    diode("d", (-0.8, 0.6), (-0.8, -0.6), ..params)
    bjt("q", (0.55, 0), ..params)

    // Light from the diode to the transistor
    let paint = cetz.util.resolve-stroke(ctx.style.ohmage.arrow.stroke).paint
    for dy in (0.12, -0.12) {
        line((-0.45, dy), (0.05, dy), mark: (end: "straight", fill: paint, scale: 0.5), stroke: ctx.style.ohmage.arrow.stroke)
    }

    anchor("a", "d.in")
    anchor("k", "d.out")
    anchor("c", "q.c")
    anchor("e", "q.e")
})
