#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    fuse("f1", (0, 0), (2, 0))
    afuse("f2", (0, -1), (2, -1))
    afuse("f2", (0, -2), (2, -2), asymmetry: 50%)
    wfuse("f3", (0, -3), (2, -3))
    sparkgap("s1", (3, 0), (5, 0))
    sparkgap("s2", (3, -1), (5, -1), enclosed: true, dot: true)
    surgearrester("g1", (3, -2), (5, -2))
    surgearrester("g2", (3, -3), (5, -3), variant: "ieee")
})

// Test decorations
#test({
    import ohmage: *
    fuse("f1", (0, 0), (2, 0), label: $V_1$, u: $u_1$, i: $i_1$, f: $f_1$)
})

// Test styling
#test({
    import ohmage: *
    fuse("f1", (0, 0), (2, 0), fill: red.lighten(50%), stroke: red)
})
