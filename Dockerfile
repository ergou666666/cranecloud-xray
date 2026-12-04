# Xray VLESS + WS for Crane Cloud
# Listens on 8080, WS path /tk-rail, UUID from env var UUID (never baked into the image)
FROM ghcr.io/xtls/xray-core:latest

COPY config.template.json /etc/xray/config.template.json
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
