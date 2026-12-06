#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

#test({
    import ohmage: *
    ldr("ld", (0, 0), (2, 0))
    thermistor("th", (3, 0), (5, 0))
    varistor("va", (6, 0), (8, 0))
    crystal("cr", (9, 0), (11, 0))
    cetz.draw.set-style(ohmage: (variant: "ieee"))
    ldr("ld-ieee", (0, 0 - 5), (2, 0 - 5))
    thermistor("th-ieee", (3, 0 - 5), (5, 0 - 5))
    varistor("va-ieee", (6, 0 - 5), (8, 0 - 5))
    crystal("cr-ieee", (9, 0 - 5), (11, 0 - 5))
})
