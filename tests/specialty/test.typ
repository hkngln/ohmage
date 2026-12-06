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
