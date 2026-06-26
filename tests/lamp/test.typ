#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap

// Test symbols
#test({
    import zap: *
    lamp("l1", (0, 0), (2, 0))
    lamp("l1", (3, 0), (5, 2))
})
