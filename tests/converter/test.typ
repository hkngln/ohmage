#import "/tests/utils.typ": test
#import "/src/lib.typ" as ohmage

// Test symbols
#test({
    import ohmage: *
    dac("da", (0, 0), (2, 0))
    adc("ad", (0, -1), (2, -1))
})

// Label anchor
#test({
    import ohmage: *
    dac("da", (0, 0), (2, 0), label: "DAC")
    adc("ad", (0, -1), (2, -1), label: "ADC")
    dac("da", (2, 0), (4, 0), label: (content: "DAC", anchor: "north", align: "south"))
    adc("ad", (2, -1), (4, -1), label: (content: "ADC", anchor: "north", align: "south"))
})
