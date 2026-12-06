#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    inductor("l1", (0, 0), (2, 0))
    inductor("l2", (0, -1), (2, -1), variant: "ieee")
})

// Test decorations
#test({
    import ohmage: *
    inductor("l1", (0, 0), (3, 0), label: $V_1$, u: $u_1$, i: $i_1$, f: $f_1$)
})

// Test decorations
#test({
    import ohmage: *
    inductor("l1", (0, 0), (2, 0), fill: red.lighten(50%), stroke: red)
})

// Test inductor cores in every direction
#test({
    import ohmage: *
    inductor("a", (0, 0), (2.5, 0), core: "iron")
    inductor("b", (5.5, 0), (3, 0), core: "ferrite")
    inductor("c", (7, -1.2), (7, 1.2), core: "iron")
})
