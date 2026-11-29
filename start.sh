
#!/bin/sh
set -eu

CONF="/data/conf/AdGuardHome.yaml"
WORK="/data/work"

mkdir -p /data/conf /data/work

# 首次安装完成后，允许反向代理转发 HTTP DoH
if [ -f "$CONF" ]; then
    if grep -q 'insecure_enabled:' "$CONF"; then
        sed -i \
          's/insecure_enabled: false/insecure_enabled: true/' \
          "$CONF"
    else
        sed -i '/^http:/a\
  doh:\
    insecure_enabled: true' "$CONF"
    fi
fi

exec /opt/adguardhome/AdGuardHome \
    --no-check-update \
    -c "$CONF" \
    -w "$WORK"
