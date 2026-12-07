#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    switch("s1", (0, 0), (2, 0))
    switch("s2", (0, -1), (2, -1), closed: true)
    reed("r1", (3, 0), (5, 0))
    reed("r2", (3, -1), (5, -1), closed: true)
    rotary("k1", (7, 0))
    rotary("k2", (9, 0), channels: 3, angle: 30deg, wiper: 0deg)
    wire("k1.in", (rel: (-0.5, 0)))
    wire("k1.out5", (rel: (0.5, 0)))
})

// Test the circuit breaker in both styles
#test({
    import ohmage: *
    breaker("a", (0, 0), (2.5, 0))
    breaker("b", (3, 0), (5.5, 0), variant: "ieee")
    breaker("c", (6.5, -1), (6.5, 1), closed: true)
})
