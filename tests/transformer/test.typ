#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    transformer("t1", (0, 0), (2, 0))
})

// Test styling
#test({
    import ohmage: *
    transformer("t1", (0, 0), (2, 0), fill: red.lighten(50%), stroke: red)
})
#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Windings with their own turns, sides, dots, taps and cores
#test({
    import ohmage: *
    transformer("fb", (0, 0), core: "ferrite", windings: ((name: "p", side: left, turns: 6, dot: "start"), (name: "aux", side: left, turns: 2, dot: "start"), (name: "s", side: right, turns: 3, dot: "end")))
    transformer("ct", (3, 0), windings: ((name: "p", turns: 4, dot: "start"), (name: "s", side: right, turns: 6, tap: true)))
    transformer("air", (6, 0), core: none, windings: ((name: "p", turns: 3), (name: "s1", side: right, turns: 2), (name: "s2", side: right, turns: 2)))
    wire("fb.s1", (rel: (0.8, 0)))
    wire("ct.s-tap", (rel: (0.8, 0)))
})
