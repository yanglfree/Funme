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

# The rules/AI code is compiled a second time into a worker so the hard-level
# search never blocks the UI thread (compute() does not spawn a thread on Web).
# The output lives under web/ so the Flutter build copies it into build/web.
echo "Compiling the AI worker..."
dart compile js -O2 -o web/ai_worker.dart.js lib/ai/ai_worker.dart

flutter build web --release --no-pub --base-href "$base_href"

cat <<EOF
Built build/web (base href: $base_href)
Serve it with any static host, e.g.:
  cd build/web && python3 -m http.server 8099
EOF
