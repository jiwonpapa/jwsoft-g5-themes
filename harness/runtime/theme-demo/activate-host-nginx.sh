#!/bin/sh
set -eu

cd "$(dirname "$0")"
install -d -m 750 /etc/nginx/tls
install -m 644 tls/theme.example.test.pem /etc/nginx/tls/theme.example.test.pem
install -m 600 tls/theme.example.test-key.pem /etc/nginx/tls/theme.example.test-key.pem
install -m 644 host-nginx.conf /etc/nginx/conf.d/50-theme.example.test.conf
nginx -t
systemctl reload nginx

