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
    register("rg", (27, 0))
    alu("al", (30, 0))
    sevenseg("ss", (33, 0), value: 8, dot: true)
    dip("ic", (41, 0), pins: 8, title: "NE555", labels: ("1": "GND", "8": "VCC"))
    dip("ic14", (44, 0), pins: 14)
    qfp("q16", (48, 0), pins: 16, title: "MCU", labels: ("1": "PA0", "16": "VCC"))
    wire("q16.pin1", (rel: (-0.5, 0)))
    qfp("q8", (52, 0), pins: 8)
    tgate("tg", (35, 0), (36.5, 0))
    tgate("ts", (37.5, 0), (39, 0), dual: false)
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

// T flip-flop, D latch and asynchronous set/reset (#33)
#test({
    import ohmage: *
    tflipflop("t", (0, 0))
    tflipflop("ta", (3, 0), async: true)
    dflipflop("da", (6, 0), async: true)
    jkflipflop("ja", (9, 0), async: true)
    dlatch("l", (12, 0))
})
