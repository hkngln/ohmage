#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    diode("d1", (0, 0), (2, 0))
    led("d2", (0, -1.5), (2, -1.5))
    photodiode("d3", (0, -3), (2, -3))
    tunnel("d4", (0, -4.5), (2, -4.5))
    zener("d5", (0, -6), (2, -6))
    schottky("d6", (0, -7.5), (2, -7.5))
    ccdiode("d7", (0, -9), (2, -9))

    // IEEE variants
    cetz.draw.set-style(ohmage: (variant: "ieee"))
    diode("d1_ieee", (3, 0), (5, 0))
    led("d2_ieee", (3, -1.5), (5, -1.5))
    photodiode("d3_ieee", (3, -3), (5, -3))
    tunnel("d4_ieee", (3, -4.5), (5, -4.5))
    zener("d5_ieee", (3, -6), (5, -6))
    schottky("d6_ieee", (3, -7.5), (5, -7.5))
    ccdiode("d7_ieee", (3, -9), (5, -9))
})

// Test styling
#test({
    import ohmage: *
    diode("d1", (0, 0), (2, 0), fill: red.lighten(50%), stroke: red + 1.3pt)

    cetz.draw.set-style(ohmage: (variant: "ieee"))
    diode("d1_ieee", (3, 0), (5, 0), fill: red.lighten(50%), stroke: red + 1.3pt)
})

