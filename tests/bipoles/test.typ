#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

#test({
    import ohmage: *
    generic("a", (0, 0), (2, 0))
    tgeneric("b", (3, 0), (5, 0))
    sgeneric("c", (6, 0), (8, 0))
    xgeneric("d", (9, 0), (11, 0))
    memristor("e", (0, -1.5), (2, -1.5))
    cpe("f", (3, -1.5), (5, -1.5))
    ecapacitor("g", (6, -1.5), (8, -1.5))
    nullator("h", (9, -1.5), (11, -1.5))
    norator("i", (0, -3), (2, -3))
    short("j", (3, -3), (5, -3))
    open("k", (6, -3), (8, -3))
    memristor("v", (12, 0), (12, -2))
    cetz.draw.set-style(ohmage: (variant: "ieee"))
    generic("a2", (0, -4.5), (2, -4.5))
})
