#!/bin/bash

PACKAGE="$1"
FILE="$2"

if ! dpkg -s "$PACKAGE" >/dev/null 2>&1; then
    apt-get install -y "$PACKAGE"
fi

if grep -q "pam_pwquality.so" "$FILE"; then
    sed -i '/pam_pwquality.so/c\password requisite pam_pwquality.so retry=3 minlen=12 minclass=3' "$FILE"
else
    sed -i '/pam_unix.so/i password requisite pam_pwquality.so retry=3 minlen=12 minclass=3' "$FILE"
fi
