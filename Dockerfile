FROM alpine:3.20
RUN apk add --no-cache curl ca-certificates \
 && ARCH=$(uname -m) \
 && case "$ARCH" in x86_64) SB_ARCH=amd64;; aarch64) SB_ARCH=arm64;; *) SB_ARCH=amd64;; esac \
 && VER=$(curl -s https://api.github.com/repos/SagerNet/sing-box/releases/latest | grep -o '"tag_name": "v[^"]*"' | head -1 | cut -d'"' -f4 | sed 's/^v//') \
 && curl -sL "https://github.com/SagerNet/sing-box/releases/download/v${VER}/sing-box-${VER}-linux-${SB_ARCH}-musl.tar.gz" -o /tmp/app.tgz \
 && tar -xzf /tmp/app.tgz -C /tmp \
 && mv /tmp/sing-box-${VER}-linux-${SB_ARCH}-musl/sing-box /usr/local/bin/app-server \
 && chmod +x /usr/local/bin/app-server \
 && rm -rf /tmp/app.tgz /tmp/sing-box-*
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 8080
CMD ["/entrypoint.sh"]
