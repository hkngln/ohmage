#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

#test({
    import ohmage: *
    acdc("a", (0, 0), (2, 0))
    dcac("b", (3, 0), (5, 0), phases: 3)
    dcdc("c", (6, 0), (8, 0))
    acac("d", (9, 0), (11, 0), phases: 3)
    acdc("e", (12, 1), (12, -1), phases: 3)
    power-converter("f", (14, 0), input: "dc", output: "dc")
    cetz.draw.set-style(ohmage: (variant: "ieee"))
    acdc("g", (0, -3), (2, -3), label: [Rectifier])
})
