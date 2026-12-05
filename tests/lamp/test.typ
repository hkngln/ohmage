#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    lamp("l1", (0, 0), (2, 0))
    lamp("l1", (3, 0), (5, 2))
})
