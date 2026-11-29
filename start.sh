
#!/bin/sh
set -eu

CONF="/opt/adguardhome/conf/AdGuardHome.yaml"
WORK="/opt/adguardhome/work"

mkdir -p "$(dirname "$CONF")" "$WORK"

# 如果已经完成初始安装，则启用反向代理模式下的 DoH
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
