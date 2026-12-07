#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test every spark and its anchors
#test({
    import ohmage: *
    sparks.voltage-divider("d", (0, 0))
    wire("d.out", (rel: (0.5, 0)))
    sparks.rc-lowpass("f", (3, 0))
    sparks.hbridge("h", (8, -4))
    sparks.rectifier-bridge("rb", (14, -2.5))
})

#test({
    import ohmage: *
    sparks.inverting-amplifier("ia", (0, 0))
    sparks.noninverting-amplifier("na", (8, 0))
    wire("ia.out", "na.in")
})
