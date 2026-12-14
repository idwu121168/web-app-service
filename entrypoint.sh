#!/bin/sh
set -e
PORT="${PORT:-8080}"
WS_PATH="${WS_PATH:-/api/stream}"
cat > /tmp/config.json <<EOF
{
  "log": { "level": "info" },
  "inbounds": [
    {
      "type": "vless",
      "tag": "in-ws",
      "listen": "0.0.0.0",
      "listen_port": ${PORT},
      "users": [ { "uuid": "${UUID}" } ],
      "transport": { "type": "ws", "path": "${WS_PATH}" }
    }
  ],
  "outbounds": [ { "type": "direct", "tag": "direct" } ]
}
EOF
exec app-server run -c /tmp/config.json
