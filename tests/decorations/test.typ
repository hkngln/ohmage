#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as zap

// Test core decoration
/*#test({
    import zap: *
    current((0, 0), (1, 0))
    voltage((1, 0), (3, 0))
    flow((3, 0), (4, 0))
})*/

// Test variants
#test({
    import zap: *
    resistor("v1", (0, 0), (2, 0), u: (content: $u_1$, variant: "straight"))
    resistor("v2", (0, 2), (2, 2), u: (content: $u_2$, variant: "curved"))
})

