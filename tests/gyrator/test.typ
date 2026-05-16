#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap

// Test symbols
#test({
    import zap: *

    gyrator("g3", (0, -2.5), (3, -2.5))
    gyrator("g3", (3, -2.5), (6, -2.5), invert: true)

    gyrator-ideal("g1", (0, 0))
    gyrator-ideal("g2", (3, 0), label: $ R_D $)
    cetz.draw.set-style(zap: (arrow: (stroke: green + 0.5pt)))
    gyrator-ideal("g2", (6, 0), label: $ R_D $)
})
