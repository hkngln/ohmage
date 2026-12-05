#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    transformer("t1", (0, 0), (2, 0))
})

// Test styling
#test({
    import ohmage: *
    transformer("t1", (0, 0), (2, 0), fill: red.lighten(50%), stroke: red)
})
