#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

#test({
    import ohmage: *
    amp("a", (0, 0))
    fdopamp("f", (2.5, 0))
    fdopamp("g", (5, 0), invert: true)
    ota("t", (7.5, 0))
    inamp("i", (10, 0))
    vga("v", (12.5, 0))
    amplifier("x", (15, 0), inputs: 2, outputs: 2, signs: false)
    wire("i.rg1", (rel: (0, 0.4)))
    wire("v.ctrl", (rel: (0, -0.4)))
})
