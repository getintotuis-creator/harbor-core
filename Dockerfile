FROM alpine:3.20
RUN apk add --no-cache ca-certificates curl tar gzip
WORKDIR /build
RUN curl -fsSL -o core.gz https://github.com/MetaCubeX/mihomo/releases/download/v1.19.33/mihomo-linux-amd64-compatible-v1.19.33.gz \
 && gzip -dc core.gz > core \
 && curl -fsSL -o caddy.tar.gz https://github.com/caddyserver/caddy/releases/download/v2.10.2/caddy_2.10.2_linux_amd64.tar.gz \
 && tar -xzf caddy.tar.gz caddy \
 && mv caddy edge \
 && curl -fsSL -o go.tar.gz https://go.dev/dl/go1.24.4.linux-amd64.tar.gz \
 && tar -xzf go.tar.gz \
 && CGO_ENABLED=0 GOOS=linux GOARCH=amd64 ./go/bin/go build -o refresh ./refresh
COPY rootfs/ /
RUN mv /build/core /usr/local/bin/core \
 && mv /build/edge /usr/local/bin/edge \
 && mv /build/refresh /usr/local/bin/refresh \
 && chmod +x /usr/local/bin/start.sh /usr/local/bin/core /usr/local/bin/edge /usr/local/bin/refresh
EXPOSE 8080
CMD ["/bin/sh", "/usr/local/bin/start.sh"]
