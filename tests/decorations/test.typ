#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

// Test standalone decorations
#test({
    import ohmage: *
    voltage((0, 0), (2, 0), content: $u$)
    flow((0, -1), (2, -1), content: $P$)
    decoration((0, -2), (2, -2), $i$)
    wire((0, -3), (2, -3), i: $i_w$, f: $f_w$)
})

// Test default placement: label, current, flow and voltage on one symbol in every direction
#test({
    import ohmage: *
    resistor("r1", (0, 0), (3, 0), label: $R_1$, i: $i_1$, u: $u_1$, f: $f_1$)
    resistor("r2", (4, 0), (4, -3), label: $R_2$, i: $i_2$, u: $u_2$)
    resistor("r3", (5, -3), (8, 0), i: $i_3$, u: $u_3$, f: $f_3$)
    resistor("r4", (3, -5), (0, -5), i: $i_4$, u: $u_4$, f: $f_4$)
    resistor("r5", (5, -5), (8, -5), u: $u_5$, label: (content: $R_5$, anchor: "south"))
})

// Test variants
#test({
    import ohmage: *
    resistor("v1", (0, 0), (2, 0), u: (content: $u_1$, shape: "straight"))
    resistor("v2", (0, 2), (2, 2), u: (content: $u_2$, shape: "curved"))
})
// Test the polarity-sign convention for voltages
#test({
    import ohmage: *
    resistor("a", (0, 0), (3, 0), label: $R$, u: (content: $v$, shape: "signs"))
    resistor("b", (4, 0), (4, -3), u: (content: $v_2$, shape: "signs", invert: true))
    voltage((0, -2), (3, -2), content: $u$, shape: "signs")
})
