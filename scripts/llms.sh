#!/usr/bin/env bash
# Writes llms.txt and llms-full.txt (README, symbol catalog, custom symbol guide) into the
# given directory, for the documentation site. The catalog tables lose their two image
# columns: a language model needs the description and the call, not the SVG paths.
set -euo pipefail
cd "$(dirname "$0")/.."
out="${1:?usage: scripts/llms.sh <output dir>}"
mkdir -p "$out"

cp docs/llms.txt "$out/llms.txt"
{
    cat README.md
    printf '\n\n'
    # Catalog table rows start with "| IEC", "| :-:" or "| ![": keep columns 3 onwards
    awk '/^\| (IEC|:-:|!\[)/ {
        n = split($0, f, " \\| ")
        row = "| " f[3]
        for (i = 4; i <= n; i++) row = row " | " f[i]
        print row
        next
    } { print }' SYMBOLS.md
    printf '\n\n'
    cat docs/custom-symbols.md
} > "$out/llms-full.txt"

# A leftover image link means the catalog layout changed and the filter above needs updating
if grep -q 'docs/gallery/svg' "$out/llms-full.txt"; then
    echo "llms-full.txt still contains catalog images" >&2
    exit 1
fi
