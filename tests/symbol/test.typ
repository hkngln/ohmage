#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

// Test rotation
#test({
    import ohmage: *
    resistor("r1", (0, 0), (2, 2))
    resistor("r1", (0, 0), (-2, -2))
    resistor("r1", (2, 0), rotate: 10deg)
})

// Test position
#test({
    import ohmage: *
    resistor("r1", (0, 0), (2, 2), position: 30%)
})

// Test nodes
#test({
    import ohmage: *
    resistor("r1", (0, 0), (2, 2), n: "*-o")
})

// Test last coordinate
#test({
    import ohmage: *
    cetz.draw.hide(resistor("r1", (0, 0), (2, 2)))
    cetz.draw.get-ctx(ctx => {
        let (ctx, coord) = cetz.coordinate.resolve(ctx, ())
        assert.eq(coord, (2, 2, 0))
    })
})

// Test scale
#test({
    import ohmage: *
    resistor("r1", (0, 0), (2, 2), scale: 1.5)
})

// Test anchors
#test({
    import ohmage: *
    resistor("r1", (0, 0), (2, 2), debug: true)
})

// Test label
#test({
    import ohmage: *
    resistor("r1", (0, 0), (2, 2), label: (content: $R_1$, distance: 1, anchor: "south", align: "west"))
})

// Test current
#test({
    import ohmage: *
    resistor("r1", (0, 0), (3, 3), i: (content: $i_1$, distance: 1, label-distance: 1, invert: true))
})

// Test voltage
#test({
    import ohmage: *
    resistor("r1", (0, 0), (3, 3), u: (content: $u_1$, distance: 1, label-distance: -.3, invert: true, anchor: "south"))
})

// Test flow
#test({
    import ohmage: *
    resistor("r1", (0, 0), (3, 3), f: (content: $f_1$, distance: 1, label-distance: -1, invert: true, anchor: "south"))
})

// Test mirrored symbols: bounds anchors keep naming the visible side
#test({
    import ohmage: *
    npn("a", (0, 0), scale: (x: 1, y: -1), label: "A")
    wire("a.north", (rel: (0, 0.3)))
    diode("d", (2, 0), (4, 0), scale: (x: 1, y: -1), label: "D")
    npn("b", (6, 0), scale: (x: -1, y: 1), label: "B")
    wire("b.east", (rel: (0.3, 0)))
})

// Test relative placement: a chain of (rel: ...) nodes lands where absolute nodes would
#test({
    import ohmage: *
    land("g1", (0, 0))
    land("g2", (rel: (3, 0)))
    land("g3", (rel: (3, 0)))
    land("h1", (0, -2))
    land("h2", (3, -2))
    land("h3", (6, -2))
})

// Test placing a symbol by one of its pins
#test({
    import ohmage: *
    wire((0, 0), (5, 0))
    opamp("u1", (1.5, 0), pin: "plus")
    npn("q1", (4, 0), pin: "b")
    opamp("u2", (1.5, -2.5), pin: "out", angle: 90deg)
    wire((0, -2.5), (3, -2.5))
})
