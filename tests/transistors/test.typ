#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    npn("Q1", (0, 0))
    pnp("Q2", (2, 0))
    npn("Q3", (0, -2), envelope: true)
    pnp("Q4", (2, -2), envelope: true)
})

// Test label position
#test({
    import ohmage: *
    npn("Q1", (0, 0), label: "NPN")
    npn("Q4", (3, 0), envelope: true, label: "NPN")
})

// Test styling
#test({
    import ohmage: *
    npn("Q1", (0, 0), stroke: red)
    npn("Q4", (2, 0), envelope: true, fill: red.lighten(50%), stroke: red)
})

// Test the semiconductor variants
#test({
    import ohmage: *
    npn("a", (0, 0), schottky: true)
    npn("b", (2.5, 0), emitters: 3)
    pnp("c", (5, 0), emitters: 2, collectors: 2)
    nmos("d", (7.5, 0), body-diode: true)
    pmos("e", (10, 0), body-diode: true)
    nmos("f", (0, -2.5), bulk: none, double-gate: true)
    wire("f.g2", (rel: (0.4, 0)))
    hemt("g", (3, -2.5))
    isfet("h", (6, -2.5))
    wire("h.ref", (rel: (0, 0.3)))
})
