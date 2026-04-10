#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap

// Test symbols
#test({
    import zap: *
    capacitor("c1", (0, 0), (2, 0))
    pcapacitor("c1", (0, -1.5), (2, -1.5))
})

// Test anchors
#test({
    import zap: *
    capacitor("c1", (0, 0), (2, 0), debug: true)
    pcapacitor("c1", (0, -1.5), (2, -1.5), debug: true)
})

// Test styling
#test({
    import zap: *
    capacitor("c1", (0, 0), (2, 0), fill: red.lighten(50%), stroke: red, distance: 1, width: 1)
})
