#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

#test({
    import ohmage: *
    acgenerator("g", (0, 0), (2, 0))
    dcgenerator("h", (3, 0), (5, 0))
    clock("c", (6, 0), (8, 0))
    oscillator("o", (9.5, 0))
    vco("v", (11, 0))
    xosc("x", (12.5, 0))
    wire("o.out", "v.in")
    cetz.draw.set-style(ohmage: (variant: "ieee"))
    clock("c2", (6, -2), (8, -2))
})
