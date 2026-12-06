#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test every RF symbol and its pins
#test({
    import ohmage: *
    microstrip("ms", (0, 0), (2, 0))
    mstub("s1", (3, 0))
    mstub("s2", (4, 0), kind: "short")
    mstub("s3", (5, 0), kind: "radial")
    rfport("p", (7, 0))
    match("m", (0, -2.5), (2, -2.5))
    wilkinson("w", (4, -2.5))
    wire("w.out1", (rel: (0.4, 0)))
    splitter("sp", (6.5, -2.5))
    coupler("c", (9, -2.5))
    wire("c.port4", (rel: (0.4, 0)))
    biast("b", (0.8, -5))
    wire("b.dc", (rel: (0, -0.4)))
    detector("d", (2.5, -5), (4.5, -5))
    swrmeter("sw", (5, -5), (7, -5))
    dipole("dp", (8, -5.5))
    loop-antenna("la", (10, -5.5))
    waves("wv", (11, -5))
})
