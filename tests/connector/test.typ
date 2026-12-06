#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

#test({
    import ohmage: *
    wire((0, 0), (2, 0), bits: 1)
    wire((0, -1), (2, -1), bits: 8)
    wire((3, 0.5), (3, -1.5), bits: 16)
    crossing("x", (5, -0.5))
    crossing("y", (6.5, -0.5), jump: false)
    wire("x.east", "y.west")
    socket("s", (8, 0))
    plug("p", (8, -1))
    bnc("b", (10, -0.5))
})
