#!/bin/sh
# Usage: fzf-projects.sh <root>...
# Lists immediate subdirs of each <root>, sorted by most-recent git activity
# (mtime of .git/logs/HEAD), falling back to the directory's own mtime.
# Requires fd (packaged as `fdfind` on Debian/Ubuntu). Works with GNU and BSD stat.
fd=$(command -v fd || command -v fdfind) || { echo "fzf-projects.sh: fd not found" >&2; exit 1; }
for root in "$@"; do
    [ -d "$root" ] || continue
    "$fd" --absolute-path --type d --hidden --exclude .git \
       --min-depth 1 --max-depth 1 . "$root" --exec sh -c '
        mtime() { stat -c %Y "$1" 2>/dev/null || stat -f %m "$1"; }
        d="$1"
        if [ -f "$d/.git/logs/HEAD" ]; then
            t=$(mtime "$d/.git/logs/HEAD")
        else
            t=$(mtime "$d")
        fi
        printf "%s\t%s\n" "$t" "$d"
    ' _ {}
done | sort -rn | cut -f2-
