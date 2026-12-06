#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

// New symbols, IEC (default) then IEEE and ANSI alias
#test({
    import ohmage: *
    varactor("v1", (0, 0), (2, 0))
    tvs("t1", (0, -1.5), (2, -1.5))
    tvs("t2", (0, -3), (2, -3), bidirectional: true)
    diac("d1", (0, -4.5), (2, -4.5))
    triac("q1", (0, -6), (2, -6))
    scr("s1", (0, -9), (2, -9))
    pvcell("p1", (0, -7.5), (2, -7.5))

    cetz.draw.set-style(ohmage: (variant: "ieee"))
    varactor("v2", (3, 0), (5, 0))
    tvs("t3", (3, -1.5), (5, -1.5))
    tvs("t4", (3, -3), (5, -3), bidirectional: true)
    diac("d2", (3, -4.5), (5, -4.5))
    triac("q2", (3, -6), (5, -6))
    scr("s2", (3, -9), (5, -9))
    scr("s3", (6, -9), (8, -9), gate: "anode")
    pvcell("p2", (3, -7.5), (5, -7.5), variant: "ansi")
})

// Vertical placement and single-node placement
#test({
    import ohmage: *
    triac("q1", (0, 2), (0, 0), label: [TRIAC])
    wire("q1.gate", (rel: (1, 0)))
    diac("d1", (3, 1))
    varactor("v1", (5, 1), angle: 90deg)
})
