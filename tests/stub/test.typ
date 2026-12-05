#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage
#import "/src/deps.typ": cetz

// Test symbol with numbers
#test({
    import ohmage: *
    cetz.draw.circle((0, 0), name: "c", stroke: red, radius: .2)
    nstub("c.north", label: $alpha_n$, n: "o-*")
    wstub("c.west", label: $alpha_w$, n: "o-*")
    sstub("c.south", label: $alpha_s$, n: "o-*")
    estub("c.east", label: $alpha_e$, n: "o-*")
})
