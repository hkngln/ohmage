#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test lamps and optics
#test({
    import ohmage: *
    neonlamp("n", (0, 0), (2, 0))
    bulb("b", (2.5, 0), (4.5, 0))
    fibre("f", (0, -1.5), (2.5, -1.5))
    mzm("m", (3, -1.5), (6, -1.5))
    wire("m.rf", (rel: (0, 0.3)))
})

// Test the mechanical analogues
#test({
    import ohmage: *
    spring("a", (0, 0), (2, 0))
    damper("b", (2.5, 0), (4.5, 0))
    inerter("c", (5, 0), (7, 0))
    mass("d", (0, -1.2), (2, -1.2))
    viscoelastic("e", (2.5, -1.2), (4.5, -1.2))
    spring("f", (6, -2), (6, 0))
})
