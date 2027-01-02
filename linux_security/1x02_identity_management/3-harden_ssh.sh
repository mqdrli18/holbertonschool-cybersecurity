#!/bin/bash

FILE="$1"

cp -p "$FILE" "$FILE.bak"

sed -i -E '/^[[:space:]]*#?[[:space:]]*(PermitRootLogin|PasswordAuthentication|PubkeyAuthentication)[[:space:]]+/Id' "$FILE"

sed -i '1i\
PermitRootLogin no\
PasswordAuthentication no\
PubkeyAuthentication yes' "$FILE"

if sshd -t -f "$FILE"; then
    systemctl reload ssh
    echo "SSH configuration successfully hardened."
else
    cp -p "$FILE.bak" "$FILE"
    echo "Configuration invalid. Original file restored."
    exit 1
fi
