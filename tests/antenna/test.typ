#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap

// Test symbols
#test({
    import zap: *
    antenna("a1", (0, 0))
})

// Test anchors
#test({
    import zap: *
    antenna("a1", (0, 0), debug: true)
})

// Test styling
#test({
    import zap: *
    antenna("a1", (0, 0), fill: red.lighten(50%), stroke: red)
})
