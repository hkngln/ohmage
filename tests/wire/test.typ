#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    swire((0, 0), (3, 2), axis: "y")
    zwire((3, 2), (5, 0), axis: "x", ratio: 2)
    wire((5, 0), (0, 0))
})

// Test decorations
#test({
    import ohmage: *
    wire((0, 0), (3, 2), i: (content: $i_1$, anchor: "south-east"))
    // horizontal and vertical wires with current (#222)
    wire((0, -1), (3, -1), i: $i_2$)
    wire((4, -1), (4, 2), i: $i_3$)
})

// Test global styling
#test({
    import ohmage: *
    cetz.draw.set-style(ohmage: (wire: (stroke: 1pt + red)))
    wire((0, 0), (3, 2), i: (content: $i_1$))
    resistor("r1", (0, 0), (4, 0))
})

// Test automatic junction dots
#set page(margin: 4pt, width: auto, height: auto)
#pagebreak(weak: true)
#ohmage.circuit(junctions: true, {
    import ohmage: *
    resistor("r1", (0, 0), (3, 0))
    resistor("r2", (3, 0), (3, -2))
    wire((3, 0), (5, 0))
    wire((0, -2), (5, -2))
    wire((1.5, 0.5), (1.5, -2.5))
    swire((4, -2), (5, -1))
})

// Test wire labels and colours
#test({
    import ohmage: *
    wire((0, 0), (3, 0), label: $V_"in"$)
    wire((0, -1), (3, -1), label: [CLK], i: $i$, stroke: blue)
    wire((4, 0), (4, -2), label: [bus], bits: 8)
    swire((5, 0), (7, -2), label: (content: [net], position: 25%, anchor: "south"), stroke: (paint: red, dash: "dashed"))
})
