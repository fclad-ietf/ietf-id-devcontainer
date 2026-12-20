#!/bin/bash
# Builds a test draft with every tool in the image; fails on any error.
set -euo pipefail
out=$(mktemp -d)
cp "$(dirname "$0")/draft.md" "$out/"
cd "$out"
kramdown-rfc draft.md > draft.xml
grep -q '<svg' draft.xml        # aasvg produced an SVG
xml2rfc --v3 --text --html draft.xml
idnits draft.xml
iddiff draft.txt draft.txt > /dev/null
