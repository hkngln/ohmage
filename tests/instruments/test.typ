#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    voltmeter("m1", (0, 0), (3, 0))
    ammeter("m2", (0, -1.5), (3, -1.5))
    ohmmeter("m3", (0, -3), (3, -3))
    wattmeter("m4", (0, -4.5), (3, -4.5))
    round-meter("m5", (4, 0), (7, 0), measurand: "X", arrow: true)
    smeter("m6", (4, -1.5), (7, -1.5), measurand: "A")
    qiprobe("p1", (8, 0), (10, 0))
    qvprobe("p2", (8, -1.5), (10, -1.5))
    qpprobe("p3", (8, -3), (10, -3))
    wire("p3.plus", (rel: (0, -0.5)))
    currtap("t1", (11, 0), (13, 0))
    wire("t1.tap", (rel: (0, -0.5)))
    thermocouple("c1", (11, -1.5), (13, -1.5))
})

// Test the oscilloscope
#test({
    import ohmage: *
    oscilloscope("o", (0, 0), (3, 0))
})
