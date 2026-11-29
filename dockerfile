
FROM adguard/adguardhome:v0.107.80

COPY start.sh /start.sh

RUN chmod +x /start.sh

ENTRYPOINT ["/bin/sh", "/start.sh"]
