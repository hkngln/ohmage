#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap

// Test symbol with numbers
#test({
    import zap: *
    dcmotor("m1", (0, 0), (3, 0))
    acmotor("m2", (0, -2), (3, -2))
})