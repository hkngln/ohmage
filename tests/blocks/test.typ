#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test every system block and the extra pins
#test({
    import ohmage: *
    adder("s", (0, 0), (1.5, 0))
    wire((0.75, -0.9), "s.bottom")
    mixer("m", (2, 0), (3.5, 0))
    wire((2.75, 0.9), "m.top")
    phaseshifter("p", (4, 0), (6, 0))
    piattenuator("pa", (6.5, 0), (8.5, 0))
    tattenuator("ta", (9, 0), (11, 0))
    fft("f", (0, -2), (2, -2))
    dsp("d", (2.5, -2), (4.5, -2))
    sinetable("st", (5, -2), (7, -2))
    sigmoid("sg", (7.5, -2), (9.5, -2))
    saturation("sa", (10, -2), (12, -2))
    twoport("tp", (0, -4), (2, -4), body: $H(s)$)
    fourport("fp", (4, -4), body: [Hyb])
    wire("fp.port3", (rel: (0.5, 0)))
})
