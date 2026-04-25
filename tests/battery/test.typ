#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap

// Test symbols
#test({
    import zap: *
    cell("b1", (0, 0), (2, 0))
    battery("b1", (0, -1.5), (2, -1.5))
    multicell("b1", (0, -3), (2, -3))
})

// Test anchors
#test({
    import zap: *
    battery("b1", (0, 0), (2, 0), debug: true)
    multicell("b1", (0, -1.5), (2, -1.5), debug: true)
})

// Test polarity
#test({
    import zap: *
    battery("b1", (0, 0), (2, 0), show-polarity: true)
    multicell("b1", (0, -1.5), (2, -1.5), show-polarity: true)
})

// Test styling
#test({
    import zap: *
    battery("b1", (0, 0), (2, 0), fill: red.lighten(50%), stroke: red, distance: 0.2, plus: (width: 1.5), minus: (stroke: 1.5pt))
})
