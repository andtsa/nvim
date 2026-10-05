#!/bin/sh
# Usage: fzf-projects.sh <root>...
# Lists immediate subdirs of each <root>, sorted by most-recent git activity
# (mtime of .git/logs/HEAD), falling back to the directory's own mtime.
for root in "$@"; do
    [ -d "$root" ] || continue
    fd --absolute-path --type d --hidden --exclude .git \
       --min-depth 1 --max-depth 1 . "$root" --exec sh -c '
        d="$1"
        if [ -f "$d/.git/logs/HEAD" ]; then
            t=$(stat -f "%m" "$d/.git/logs/HEAD")
        else
            t=$(stat -f "%m" "$d")
        fi
        printf "%s\t%s\n" "$t" "$d"
    ' _ {}
done | sort -rn | cut -f2-
