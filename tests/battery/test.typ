#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    cell("b1", (0, 0), (2, 0))
    battery("b1", (0, -1.5), (2, -1.5))
    multicell("b1", (0, -3), (2, -3))
})

// Test anchors
#test({
    import ohmage: *
    battery("b1", (0, 0), (2, 0), debug: true)
    multicell("b1", (0, -1.5), (2, -1.5), debug: true)
})

// Test polarity
#test({
    import ohmage: *
    battery("b1", (0, 0), (2, 0), polarity: true)
    multicell("b1", (0, -1.5), (2, -1.5), polarity: true)
})

// Test styling
#test({
    import ohmage: *
    battery("b1", (0, 0), (2, 0), stroke: red, distance: 0.2)
})
