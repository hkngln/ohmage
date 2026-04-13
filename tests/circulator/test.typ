#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap
#import "/src/deps.typ": cetz

// Test symbols
#test({
    import zap: *
    circulator("c1", (0, 0), (2, 0))
})
