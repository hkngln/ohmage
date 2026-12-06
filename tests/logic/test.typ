#import "/tests/utils.typ": test
#import "/src/lib.typ"

// Check even vertical distribution and centered output with multiple inputs.
#test({
    import lib: *

    land("g1", (0, 0))
    lnot("g2", (1.5, 0))
    lnor("g3", (3, 0))
    lxor("g4", (4.5, 0))
    lnand("g5", (6, 0))
    // buffer, both spellings (#250)
    lbuf("g6", (7.5, 0))
    lnot("g7", (9, 0), invert: false)
    // Schmitt triggers (#28)
    schmitt("g8", (10.5, 0))
    ischmitt("g9", (12, 0))

    cetz.draw.set-style(ohmage: (variant: "ieee"))
    land("g1", (0, -2))
    lnot("g2", (1.5, -2))
    lnor("g3", (3, -2))
    lxor("g4", (4.5, -2))
    lnand("g5", (6, -2))
})

// Check multi-input behavior also works for inverted outputs.
#test({
    import lib: *

    lnor("g1", (0, 0), inputs: 5)
    wstub("g1.in1", label: "A")
    wstub("g1.in2", label: "B")
    wstub("g1.in3", label: "C")
    wstub("g1.in4", label: "D")
    wstub("g1.in5", label: "E")
    estub("g1.out", label: "NOR")

    lnor("g2", (4, 0), inputs: 5, variant: "ieee")
    wstub("g2.in1", label: "A")
    wstub("g2.in2", label: "B")
    wstub("g2.in3", label: "C")
    wstub("g2.in4", label: "D")
    wstub("g2.in5", label: "E")
    estub("g2.out", label: "NOR")
})

// Check lower input count layout for a standard gate.
#test({
    import lib: *

    land("g3", (0, 0), inputs: 2)
    wstub("g3.in1", label: "A")
    wstub("g3.in2", label: "B")
    estub("g3.out", label: "AND")
})

// Check minimum supported input count (single-input NOT gate).
#test({
    import lib: *

    lnot("g4", (0, 0))
    wstub("g4.in1", label: "A")
    estub("g4.out", label: "NOT")
})

// Test the tri-state buffer in both styles
#test({
    import ohmage: *
    ltristate("t", (0, 0))
    wire("t.en", (rel: (0, 0.3)))
    ltristate("u", (2.5, 0), variant: "ieee", invert: true)
})
