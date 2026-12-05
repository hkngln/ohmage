#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    antenna("a1", (0, 0))
})

// Test anchors
#test({
    import ohmage: *
    antenna("a1", (0, 0), debug: true)
})

// Test styling
#test({
    import ohmage: *
    antenna("a1", (0, 0), fill: red.lighten(50%), stroke: red)
})
