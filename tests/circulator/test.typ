#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage
#import "/src/deps.typ": cetz

// Test symbols
#test({
    import ohmage: *
    circulator("c1", (0, 0), (2, 0))
})
