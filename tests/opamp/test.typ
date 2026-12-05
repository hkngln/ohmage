#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    opamp("o1", (0, 0))
})

// Test label position
#test({
    import ohmage: *
    opamp("o1", (0, 0), label: "OP131")
})

// Test styling
#test({
    import ohmage: *
    opamp("o1", (0, 0), fill: red.lighten(50%), stroke: red)
})

// Test anchors
#test({
    import ohmage: *
    opamp("o1", (0, 0), debug: true)
})
