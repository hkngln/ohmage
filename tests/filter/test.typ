#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test every filter kind in both styles, with one-node placement
#test({
    import ohmage: *
    let kinds = ("lowpass", "highpass", "bandpass", "bandstop", "allpass", "notch", "resonant")
    for (i, k) in kinds.enumerate() {
        filter("a" + str(i), (i * 2.2, 0), (i * 2.2 + 1.8, 0), kind: k)
        filter("b" + str(i), (i * 2.2, -1.6), (i * 2.2 + 1.8, -1.6), kind: k, variant: "ieee")
    }
    lowpass("c", (0, -3.5), label: [LPF])
    wire("c.out", (rel: (0.5, 0)))
})
