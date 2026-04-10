#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as zap

// Test symbols
#test({
    import zap: *
    swire((0, 0), (3, 2), axis: "y")
    zwire((3, 2), (5, 0), axis: "x", ratio: 2)
    wire((5, 0), (0, 0))
})

// Test decorations
#test({
    import zap: *
    wire((0, 0), (3, 2), i: (content: $i_1$, anchor: "south-east"))
})

// Test global styling
#test({
    import zap: *
    cetz.draw.set-style(zap: (wire: (stroke: 1pt + red)))
    wire((0, 0), (3, 2), i: (content: $i_1$))
    resistor("r1", (0, 0), (4, 0))
})
