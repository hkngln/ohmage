#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as zap

// Test rotation
#test({
    import zap: *
    resistor("r1", (0, 0), (2, 2))
    resistor("r1", (0, 0), (-2, -2))
    resistor("r1", (2, 0), rotate: 10deg)
})

// Test position
#test({
    import zap: *
    resistor("r1", (0, 0), (2, 2), position: 30%)
})

// Test nodes
#test({
    import zap: *
    resistor("r1", (0, 0), (2, 2), n: "*-o")
})

// Test last coordinate
#test({
    import zap: *
    cetz.draw.hide(resistor("r1", (0, 0), (2, 2)))
    cetz.draw.get-ctx(ctx => {
        let (ctx, coord) = cetz.coordinate.resolve(ctx, ())
        assert.eq(coord, (2, 2, 0))
    })
})

// Test scale
#test({
    import zap: *
    resistor("r1", (0, 0), (2, 2), scale: 1.5)
})

// Test anchors
#test({
    import zap: *
    resistor("r1", (0, 0), (2, 2), debug: true)
})

// Test label
#test({
    import zap: *
    resistor("r1", (0, 0), (2, 2), label: (content: $R_1$, distance: 1, anchor: "south", align: "west"))
})

// Test current
#test({
    import zap: *
    resistor("r1", (0, 0), (3, 3), i: (content: $i_1$, distance: 1, label-distance: 1, invert: true))
})

// Test voltage
#test({
    import zap: *
    resistor("r1", (0, 0), (3, 3), u: (content: $u_1$, distance: 1, label-distance: -.3, invert: true, anchor: "south"))
})

// Test flow
#test({
    import zap: *
    resistor("r1", (0, 0), (3, 3), f: (content: $f_1$, distance: 1, label-distance: -1, invert: true, anchor: "south"))
})
