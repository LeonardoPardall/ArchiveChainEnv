#!/bin/sh

cat > proxy.conf.json <<EOF
{
  "/storage/*": {
    "target": "${STORAGE}",
    "secure": false,
    "changeOrigin": true,
    "logLevel": "debug"
  },
  "/explorer/*": {
    "target": "${EXPLORER}",
    "secure": false,
    "changeOrigin": true,
    "logLevel": "debug"
  },
  "/noFrame": {
    "target": "https://arquivo.pt",
    "secure": true,
    "changeOrigin": true,
    "logLevel": "debug"
  }
}
EOF

exec npx ng serve \
  --host 0.0.0.0 \
  --proxy-config proxy.conf.json