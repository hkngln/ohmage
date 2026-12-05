#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

// Test core decoration
//#test({
//    import ohmage: *
//    voltage((1, 0), (3, 0))
//})

// Test variants
#test({
    import ohmage: *
    resistor("v1", (0, 0), (2, 0), u: (content: $u_1$, shape: "straight"))
    resistor("v2", (0, 2), (2, 2), u: (content: $u_2$, shape: "curved"))
})