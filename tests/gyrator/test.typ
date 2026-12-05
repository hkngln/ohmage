#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *

    gyrator("g1", (0, 0), (3, 0))
    gyrator("g2", (3, 0), (6, 0), invert: true)
    gyrator("g3", (0, -2), (3, -2), label: $ phi $)
    gyrator("g4", (3, -2), (6, -2), label: (content: $ Lambda $, anchor: "north", align: "south"))
    gyrator("g5", (1.5, -5), (1.5, -3))
    cetz.draw.set-style(ohmage: (arrow: (stroke: red + 0.5pt)))
    gyrator("g6", (4.5, -3), (4.5, -5))
})

#test({
    import ohmage: *

    igyrator("g1", (0, 0))
    igyrator("g2", (3, 0), label: $ R_D $)
    cetz.draw.set-style(ohmage: (arrow: (stroke: green + 0.5pt)))
    igyrator("g2", (6, 0), label: $ R_D $, invert: true)
})