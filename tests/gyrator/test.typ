#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap

// Test symbols
#test({
    import zap: *

    gyrator("g1", (0, 0))
    gyrator("g1", (0, 4), padding: 0)
})
