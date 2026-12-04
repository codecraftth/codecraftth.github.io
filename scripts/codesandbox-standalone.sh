#!/usr/bin/env bash
# One-time setup for a STANDALONE CodeSandbox Devbox (not linked to Git).
# Copies the CODECRAFT site files into the current folder, adds a
# .codesandbox/tasks.json so the site starts automatically on port 8000,
# then starts it.
#
# Usage (in the CodeSandbox terminal, inside /project/workspace):
#   curl -fsSL https://raw.githubusercontent.com/codecraftth/codecraftth.github.io/main/scripts/codesandbox-standalone.sh | bash
set -euo pipefail

SRC="https://codeload.github.com/codecraftth/kuroya/tar.gz/refs/heads/arena/6187de3a-kuroya"
DEST="${DEST:-$PWD}"
PORT="${PORT:-8000}"

echo "==> Downloading CODECRAFT site files (~160 MB)..."
mkdir -p "$DEST"
# If kuroya is private, set GH_TOKEN (read-only token for kuroya) first.
AUTH=()
[ -n "${GH_TOKEN:-}" ] && AUTH=(-H "Authorization: Bearer ${GH_TOKEN}")
curl -fsSL "${AUTH[@]}" "$SRC" | tar -xz -C "$DEST" --strip-components=2 --wildcards '*/codecraft/*'
test -f "$DEST/index.html" || { echo "index.html not found after download" >&2; exit 1; }

echo "==> Writing server + CodeSandbox task..."
cat > "$DEST/serve.py" <<'PY'
import functools, http.server, mimetypes, os
mimetypes.add_type("application/wasm", ".wasm")
mimetypes.add_type("text/javascript", ".js")
ROOT = os.path.dirname(os.path.abspath(__file__))
PORT = int(os.environ.get("PORT", "8000"))
class H(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        p = self.path.split("?", 1)[0]
        if p in ("/", "/index.html", "/sw.js") or p.startswith("/offline-manifest"):
            self.send_header("Cache-Control", "no-cache")
        super().end_headers()
h = functools.partial(H, directory=ROOT)
with http.server.ThreadingHTTPServer(("0.0.0.0", PORT), h) as s:
    print(f"CODECRAFT running on port {PORT}", flush=True)
    s.serve_forever()
PY

mkdir -p "$DEST/.codesandbox"
cat > "$DEST/.codesandbox/tasks.json" <<JSON
{
  "\$schema": "https://codesandbox.io/schemas/tasks.json",
  "tasks": {
    "website": {
      "name": "CODECRAFT website",
      "command": "if command -v python3 >/dev/null; then python3 serve.py; else npx --yes http-server . -p $PORT -a 0.0.0.0 -c-1; fi",
      "runAtStart": true,
      "preview": { "port": $PORT }
    }
  }
}
JSON

echo "==> Done. Files are now part of this sandbox (no Git link)."
if [ "${NO_START:-}" != "1" ]; then
  cd "$DEST"
  if command -v python3 >/dev/null; then exec python3 serve.py; else exec npx --yes http-server . -p "$PORT" -a 0.0.0.0 -c-1; fi
fi
