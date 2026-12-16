#!/bin/sh
# Usage: fzf-cd.sh <root> [max-depth]
# Lists directories under <root> in breadth-first order (shallowest first).
# Requires fd (packaged as `fdfind` on Debian/Ubuntu).
root="$1"
maxdepth="${2:-4}"
fd=$(command -v fd || command -v fdfind) || { echo "fzf-cd.sh: fd not found" >&2; exit 1; }
"$fd" --absolute-path --type d --hidden \
   --exclude .git --exclude node_modules \
   --max-depth "$maxdepth" . "$root" \
| awk -F/ '{print NF, $0}' \
| sort -n -s \
| cut -d' ' -f2-
