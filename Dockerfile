# Xray VLESS + WS for Crane Cloud
# Listens on 8080, WS path /tk-rail, UUID from env var UUID (never baked into the image)
# ghcr.io/xtls/xray-core is distroless (no /bin/sh, no sed), so bring in busybox
# from alpine to provide /bin/sh and sed for entrypoint.sh.
FROM alpine:latest AS busybox
FROM ghcr.io/xtls/xray-core:latest
COPY --from=busybox /bin/busybox /bin/busybox
SHELL ["/bin/busybox", "sh", "-c"]
RUN /bin/busybox ln -sf /bin/busybox /bin/sh && /bin/busybox ln -sf /bin/busybox /bin/sed
COPY config.template.json /etc/xray/config.template.json
COPY --chmod=0755 entrypoint.sh /entrypoint.sh
EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
