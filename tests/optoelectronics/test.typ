#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

#test({
    import ohmage: *
    igbt("ig", (0, 0))
    phototransistor("pt", (2, 0), envelope: true)
    darlington("dl", (4, 0))
    darlington("dp", (4, -3), polarisation: "pnp")
    ujt("uj", (7, 0), base: "p")
    optocoupler("oc", (10, 0))
    hall("hl", (13, 0))
    cetz.draw.set-style(ohmage: (variant: "ieee"))
    igbt("ig-ieee", (0, 0 - 5))
    phototransistor("pt-ieee", (2, 0 - 5), envelope: true)
    darlington("dl-ieee", (4, 0 - 5))
    ujt("uj-ieee", (7, 0 - 5), base: "p")
    optocoupler("oc-ieee", (10, 0 - 5))
    hall("hl-ieee", (13, 0 - 5))
})
