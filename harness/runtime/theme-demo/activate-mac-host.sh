#!/bin/sh
set -eu

host_line="192.0.2.10 theme.example.test"
if ! awk '$1 == "192.0.2.10" { for (i = 2; i <= NF; i++) if ($i == "theme.example.test") found = 1 } END { exit !found }' /etc/hosts; then
    printf '\n%s\n' "$host_line" >> /etc/hosts
fi

dscacheutil -flushcache
killall -HUP mDNSResponder 2>/dev/null || true
