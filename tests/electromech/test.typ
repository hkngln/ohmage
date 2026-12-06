#import "/tests/utils.typ": test
#import "/src/deps.typ": cetz
#import "/src/lib.typ" as ohmage

#test({
    import ohmage: *
    spdt("sp", (0, 0), throw: "down")
    dpdt("dp", (2, 0))
    relay("rl", (5, 0))
    speaker("ls", (8, 0))
    microphone("mc", (9, 0), (11, 0))
    buzzer("bz", (12, 0), (14, 0))
    connector("jc", (16, 0), pins: 3)
    testpoint("tp", (18, 0))
    cetz.draw.set-style(ohmage: (variant: "ieee"))
    spdt("sp-ieee", (0, 0 - 5), throw: "down")
    dpdt("dp-ieee", (2, 0 - 5))
    relay("rl-ieee", (5, 0 - 5))
    speaker("ls-ieee", (8, 0 - 5))
    microphone("mc-ieee", (9, 0 - 5), (11, 0 - 5))
    buzzer("bz-ieee", (12, 0 - 5), (14, 0 - 5))
    connector("jc-ieee", (16, 0 - 5), pins: 3)
    testpoint("tp-ieee", (18, 0 - 5))
})
