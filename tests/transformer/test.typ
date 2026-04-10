#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap

// Test symbols
#test({
    import zap: *
    transformer("t1", (0, 0), (2, 0))
})

// Test styling
#test({
    import zap: *
    transformer("t1", (0, 0), (2, 0), fill: red.lighten(50%), stroke: red)
})
