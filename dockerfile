
FROM adguard/adguardhome:v1.0.0

COPY start.sh /start.sh

RUN chmod +x /start.sh

ENTRYPOINT ["/bin/sh", "/start.sh"]
