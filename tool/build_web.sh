#!/usr/bin/env bash
# Builds the Web target into build/web.
#
# Usage: tool/build_web.sh [base-href]
#
# `base-href` defaults to `/`; pass e.g. `/funme/` when hosting under a
# sub-directory. CanvasKit, fonts and audio are all served from the same origin,
# so the result is a self-contained static site.
set -euo pipefail
cd "$(dirname "$0")/.."

base_href="${1:-/}"

flutter build web --release --no-pub --base-href "$base_href"

cat <<EOF
Built build/web (base href: $base_href)
Serve it with any static host, e.g.:
  cd build/web && python3 -m http.server 8099
EOF
