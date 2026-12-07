# Contributing to Ohmage

Thanks for taking the time to help. New symbols, fixes, better examples and bug reports are all welcome. This page explains how the project is organised so your change lands without surprises.

> [!CAUTION]
> **Please don't upload copies of standards documents** (IEC, IEEE, DIN, ISO): no scans, screenshots, PDFs or pasted text, in issues or pull requests. Referring to a standard by name and clause is fine and helpful, but the documents themselves are copyrighted, and I will remove that content. Wikipedia, other freely licensed sources or your own sketch (for example in [tldraw](https://www.tldraw.com)) work well instead.

## Branches and releases

- Start every change on its own branch off `dev` (`feat/...`, `fix/...`, `docs/...`) and open the pull request against `dev`.
- `main` only receives merges from `dev`, and every merge into `main` is a release.
- Versions are CalVer, `YY.M.N`: `26.12.0` is the first release of December 2026, `26.12.1` the next one, `27.1.0` the first of January 2027. The release workflow bumps `typst.toml`, tags the release, publishes it on GitHub and merges `main` back into `dev`.

## Adding a symbol

1. Draw it in `src/symbols/` and export it from `src/lib.typ`. Reusing an existing style key (like `"diode"`) keeps it consistent with its family.
2. Make sure it works in both `variant: "iec"` and `variant: "ieee"`, placed horizontally, vertically and on a single point.
3. Add a test under `tests/`.
4. Add one line for it in `docs/gallery/entries.typ`. CI renders the IEC and IEEE images and the pin map, and regenerates `SYMBOLS.md` and `docs/gallery/pins.json` on `dev`, so you don't need to commit them yourself. To preview locally, run `./scripts/gallery.sh`. The pin map finds the symbol's anchors by itself; if your symbol is built from other symbols, list its own anchors in `only` in `docs/gallery/pins.typ`, otherwise the children's names show up as pins.

## Pull requests

- Keep each pull request to one fix, feature or symbol.
- Start the title with a conventional prefix: `feat:`, `feat(symbol):`, `fix:`, `docs:`, `chore:`, `refactor:`. For example: `feat(symbol): add varactor diode`.
- Explain briefly what changed and why. For visual changes, a before and after image helps a lot.
- Format the code with `typstyle -l 180 -t 4 -i src`.
- Run the tests with `tt run --no-fail-fast` ([Tytanic](https://github.com/typst-community/tytanic)) and update the references if your change is meant to alter them.

## Using AI tools

There are no restrictions on using AI tools. Whatever tools you use, make sure that:

- You understand every line you submit and can explain it in review.
- You have compiled it and looked at the rendered result yourself; for symbols, check them against a reliable reference rather than trusting the generated geometry.
- You don't submit anything you aren't allowed to distribute under the MIT license.

## Credits

Ohmage continues [Zap](https://codeberg.org/grangelouis/zap) by Louis Grange. When you port an idea, issue or patch from Zap or anywhere else, credit the original author in the commit message.
