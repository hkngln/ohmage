#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbol
#test({
    import ohmage: *
    dcmotor("m1", (0, 0), (3, 0))
    acmotor("m2", (0, -1.5), (3, -1.5))
})

// Sign rotation
#test({
    import ohmage: *
    dcmotor("m1", (0, 0), (3, 3))
    acmotor("m2", (0, -1.5), (3, 1.5))
})

// Sign scaling
#test({
    import ohmage: *
    dcmotor("m1", (0, 0), (3, 0), scale: 0.6)
    acmotor("m2", (0, -1.5), (3, -1.5), scale: 0.6)
})