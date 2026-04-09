#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap
#import "/src/deps.typ": cetz

// Test symbols
#test({
    import zap: *
    nobutton("b1", (0, 0), (3, 0))
    ncbutton("b2", (3, 0), (6, 0))
    ncibutton("b3", (0, -2), (3, -2))
    ncibutton("b4", (3, -2), (6, -2), head: "mushroom")
    ncibutton("b3", (0, -4), (3, -4), latching: true)
    ncibutton("b4", (3, -4), (6, -4), head: "mushroom", latching: true)
})

// Test anchors
#test({
    import zap: *
    nobutton("b1", (0, 0), (3, 0), debug: true)
    ncbutton("b2", (3, 0), (6, 0), debug: true)
    ncibutton("b3", (0, -2), (3, -2), debug: true)
    ncibutton("b4", (3, -2), (6, -2), head: "mushroom", debug: true)
    ncibutton("b3", (0, -4), (3, -4), latching: true, debug: true)
    ncibutton("b4", (3, -4), (6, -4), head: "mushroom", latching: true, debug: true)
})

