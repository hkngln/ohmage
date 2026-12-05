#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    vsource("v1", (0, 0), (2, 0))
    vsource("v2", (0, -1.5), (2, -1.5), variant: "ieee")
    acvsource("v3", (0, -3), (2, -3))
    dvsource("v4", (0, -4.5), (2, -4.5))
    vsource("v5", (0, -6), (2, -6), current: "saw")
    vsource("v6", (0, -7.5), (2, -7.5), current: "tri")
    vsource("v7", (0, -9), (2, -9), current: "rect")
    vsource("v8", (0, -10.5), (2, -10.5), current: "sin")
})

// Test rotation (horizontal ac symbol)
#test({
    import ohmage: *
    acvsource("v2", (0, 0), (2, 2))
})

// Test decorations
#test({
    import ohmage: *
    vsource("v1", (0, 0), (2, 0), label: $V_1$, u: $u_1$, i: $i_1$, f: $f_1$)
})

// Test styling
#test({
    import ohmage: *
    vsource("v1", (0, 0), (2, 0), fill: red.lighten(90%), stroke: 1pt + red)
})
