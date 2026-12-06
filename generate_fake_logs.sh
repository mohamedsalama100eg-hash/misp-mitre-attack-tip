#!/usr/bin/env bash
# Generates a small simulated proxy log: 3 benign entries and 2 entries hitting MISP IOCs.
OUT=/tmp/fake_proxy.log
ts() { date '+%Y-%m-%d %H:%M:%S'; }

cat > "$OUT" <<LOG
$(ts) src_ip=192.168.88.50 user=ahmed dest_ip=8.8.8.8 dest_domain=google.com action=allowed
$(ts) src_ip=192.168.88.51 user=sara dest_ip=1.1.1.1 dest_domain=microsoft.com action=allowed
$(ts) src_ip=192.168.88.52 user=omar dest_ip=203.0.113.45 dest_domain=secure-login-update.example action=allowed
$(ts) src_ip=192.168.88.53 user=mona dest_ip=9.9.9.9 dest_domain=github.com action=allowed
$(ts) src_ip=192.168.88.50 user=ahmed dest_ip=198.51.100.77 dest_domain=files-sync-cdn.example action=allowed
LOG

echo "Wrote $OUT"
