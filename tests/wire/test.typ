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
