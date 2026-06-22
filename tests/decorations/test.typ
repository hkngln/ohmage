#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as zap

// Test core decoration
#test({
    import zap: *
    voltage((1, 0), (3, 0))
})