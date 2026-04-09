#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap

// Test symbols
#test({
    import zap: *
    inductor("l1", (0, 0), (2, 0))
    inductor("l2", (0, -1), (2, -1), variant: "ieee")
    inductor("l2", (0, -2), (2, -2), variant: "alt")
})

// Test decorations
#test({
    import zap: *
    inductor("l1", (0, 0), (3, 0), label: $V_1$, u: $u_1$, i: $i_1$, f: $f_1$)
})

// Test decorations
#test({
    import zap: *
    inductor("l1", (0, 0), (2, 0), fill: red.lighten(50%), stroke: red)
})
