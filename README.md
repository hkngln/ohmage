# Ohmage for Typst

>[!NOTE]
>**Ohmage is a fork of [Zap](https://codeberg.org/grangelouis/zap)** by [Louis Grange](https://codeberg.org/grangelouis), continued after the original project stopped being maintained.
>
>All credit for the original design and symbols goes to Louis Grange and the [Zap contributors](https://codeberg.org/grangelouis/zap/activity/contributors). Ohmage starts from Zap 0.6.0 and keeps its full commit history.

**Ohmage** ⚡ is a Typst package that makes drawing electronic circuits simple and intuitive 💥. It's the first circuit library inspired by widely recognized standards 🧷 like **IEC** and **IEEE/ANSI**. Unlike circuitikz in LaTeX (2007), its design philosophy balances ease of use with powerful customization, avoiding any awkward syntax.

[Documentation](https://github.com/hkngln/ohmage) – [Symbol catalog](SYMBOLS.md) – [Examples](https://github.com/hkngln/ohmage/blob/main/examples)

## Examples

You can find the full list of examples [here](https://github.com/hkngln/ohmage/blob/main/examples).

### Operational amplifier

![Operational amplifier example](https://github.com/hkngln/ohmage/raw/main/examples/example1.svg)

### MicroController Unit
 
![MicroController Unit example](https://github.com/hkngln/ohmage/raw/main/examples/example2.svg)

### Logic circuit

![Logic circuit example](https://github.com/hkngln/ohmage/raw/main/examples/example3.svg)

## Quick usage

```typst
#import "@preview/ohmage:26.12.0"

#ohmage.circuit({
    import ohmage: *
    
    // Here is a minimalist example
    node("B", (0, 0))
    resistor("r1", "B", (rel: (0, 4)), i: $i_1$)
})
```

## Online documentation

You can find the full documentation 📚 [available online](https://github.com/hkngln/ohmage). It provides comprehensive guides, a detailed list of components, styling options, and example codes to get you started easily.

## Contributing

I highly welcome contributions 🌱! Creating and maintaining Ohmage takes time and love. If you'd like to help, check out the [contribution procedure](https://github.com/hkngln/ohmage/blob/main/CONTRIBUTING.md) and join the journey 🤩!

## Legal disclaimer

This project is an independent, open-source library licensed under [MIT](https://github.com/hkngln/ohmage/blob/main/LICENSE) with symbols generated algorithmically from scratch. While inspired by international conventions (IEC, IEEE) for compatibility, Ohmage is **not affiliated with or certified by** any standards body. These are stylistic approximations for illustration. For safety-critical or regulatory compliance, please consult official standards and [create custom symbols](https://github.com/hkngln/ohmage#custom).