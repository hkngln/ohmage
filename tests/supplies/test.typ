#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    vcc("vcc", (0, 0))
    vee("vee", (1, 0))
    ground("gnd", (2, 0))
    frame("fr", (3, 0))
    earth("ea", (4, 0))
    rground("rg", (5, 0))
})

// Test label position
#test({
    import ohmage: *
    vcc("vcc", (0, 0), label: "VCC")
    vee("vee", (1, 0), label: "VEE")
})

// Test default anchor
#test({
    import ohmage: *
    vcc("vcc", (0, 0))
    vee("vee", (1, 0))
    ground("gnd", (2, 0))
    frame("fr", (3, 0))
    earth("ea", (4, 0))
    rground("rg", (5, 0))
    wire("vcc", "vee", "gnd", "fr", "ea", "rg")
})

// Test styling
#test({
    import ohmage: *
    vcc("v1", (0, 0), stroke: 1pt + red)
})

// Protective, noiseless and tailless earth (#32)
#test({
    import ohmage: *
    pground("pg", (0, 0))
    nground("ng", (1.5, 0))
    tlground("tg", (3, 0))
    earth("ep", (4.5, 0), kind: "protective", tail: false)
})
