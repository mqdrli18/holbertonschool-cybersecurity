#!/bin/bash

mkdir -p "$1"
chown root:"$2" "$1"
chmod 2750 "$1"

cat > /etc/logrotate.d/app <<'EOF'
/var/log/app/*.log {
    daily
    rotate 7
    missingok
    notifempty
    create 0640 root www-data
}
EOF
