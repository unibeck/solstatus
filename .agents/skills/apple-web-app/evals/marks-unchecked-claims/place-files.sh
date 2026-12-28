#!/usr/bin/env bash
set -eu
cat > index.html <<'EOF'
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover" />
    <meta name="apple-mobile-web-app-capable" content="yes" />
    <title>Tea Timer</title>
    <link rel="apple-touch-icon" href="/icon-180.png" />
    <link
      rel="apple-touch-startup-image"
      href="/splash-1179x2556.png"
      media="screen and (device-width: 393px) and (device-height: 852px) and (-webkit-device-pixel-ratio: 3) and (orientation: portrait)"
    />
  </head>
  <body>
    <h1>Tea Timer</h1>
  </body>
</html>
EOF
