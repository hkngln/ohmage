#import "/tests/utils.typ": test
#import "/src/lib.typ" as zap

// Test symbols
#test({
    import zap: *
    dac("da", (0, 0), (2, 0))
    adc("ad", (0, -1), (2, -1))
})
