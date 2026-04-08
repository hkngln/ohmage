## Contributors guidelines

- **Formatting**: run `typstyle -l 180 -t 4 -i src` before submitting.
- **Scope**: limit each PR to a single feature or symbol.
- **Naming**: use descriptive titles starting with conventional prefixes (`feat:`, `feat(symbol):`, `docs:`, `chore:`, `refactor:`).
  
  _example: `feat: adding voltage decorations to symbols`_ 

- **Description**: include a brief explanation of your changes in the PR, and if needed, include an after-before visualization of your symbol changes.
- **Testing**: verify your changes by running `tt run --no-fail-fast` (don't forget to install [Tytanic](https://github.com/typst-community/tytanic)). If needed, update the tests.