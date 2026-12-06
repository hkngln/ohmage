#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

#test({
    import ohmage: *
    hadder("ha", (0, 0))
    fadder("fa", (3, 0))
    mux("mx", (6, 0), inputs: 8)
    demux("dm", (9, 0))
    encoder("en", (12, 0))
    decoder("de", (15, 0), inputs: 3)
    counter("ct", (18, 0))
    shiftreg("sr", (21, 0))
    comparator("cp", (24, 0))
    cetz.draw.set-style(ohmage: (variant: "ieee"))
    hadder("ha-ieee", (0, 0 - 5))
    fadder("fa-ieee", (3, 0 - 5))
    mux("mx-ieee", (6, 0 - 5), inputs: 8)
    demux("dm-ieee", (9, 0 - 5))
    encoder("en-ieee", (12, 0 - 5))
    decoder("de-ieee", (15, 0 - 5), inputs: 3)
    counter("ct-ieee", (18, 0 - 5))
    shiftreg("sr-ieee", (21, 0 - 5))
    comparator("cp-ieee", (24, 0 - 5))
})
