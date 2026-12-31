#!/bin/bash
grep "$2" "$1" | sed -n 's/.*cmd=\([^& ]*\).*/\1/p' | head -n 1 | base64 -d > "$3"
[ -s "$3" ] || exit 1
