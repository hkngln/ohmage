#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    switch("s1", (0, 0), (2, 0))
    switch("s2", (0, -1), (2, -1), closed: true)
})
