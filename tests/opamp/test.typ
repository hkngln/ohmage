#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap

// Test symbols
#test({
    import zap: *
    opamp("o1", (0, 0))
})

// Test label position
#test({
    import zap: *
    opamp("o1", (0, 0), label: "OP131")
})

// Test styling
#test({
    import zap: *
    opamp("o1", (0, 0), fill: red.lighten(50%), stroke: red)
})

// Test anchors
#test({
    import zap: *
    opamp("o1", (0, 0), debug: true)
})
