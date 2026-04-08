#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap
#import "/src/deps.typ": cetz

// Test CeTZ shapes styling
#test({
    import zap: *
    cetz.draw.set-style(rect: (stroke: 1pt + red))

    cetz.draw.rect((0, 0), (3, 3))
})
