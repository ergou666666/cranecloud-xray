# Xray VLESS + WS for Crane Cloud
# Alpine-based (has /bin/sh) — the xtls/xray-core image is distroless and has no
# shell, so RUN chmod / entrypoint.sh cannot run on it.
# Listens on 8080, WS path /tk-rail, UUID from env var UUID (never baked in)
FROM alpine:3.20

RUN apk add --no-cache ca-certificates curl unzip \
  && curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
  && unzip /tmp/xray.zip -d /usr/local/bin/ xray \
  && chmod +x /usr/local/bin/xray \
  && rm /tmp/xray.zip \
  && mkdir -p /etc/xray /usr/local/etc/xray

COPY config.template.json /etc/xray/config.template.json
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/bin/sh", "/entrypoint.sh"]
