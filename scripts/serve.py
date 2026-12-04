"""Serve the CODECRAFT static site from .site/codecraft on 0.0.0.0:PORT."""
import functools
import http.server
import mimetypes
import os
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent / ".site" / "codecraft"
PORT = int(os.environ.get("PORT", "8000"))

# Make sure WebAssembly and modern assets get correct MIME types.
mimetypes.add_type("application/wasm", ".wasm")
mimetypes.add_type("text/javascript", ".js")
mimetypes.add_type("text/javascript", ".mjs")
mimetypes.add_type("application/json", ".json")
mimetypes.add_type("application/manifest+json", ".webmanifest")


class Handler(http.server.SimpleHTTPRequestHandler):
    def end_headers(self):
        path = self.path.split("?", 1)[0]
        if path in ("/", "/index.html", "/sw.js") or (
            path.startswith("/offline-manifest") and path.endswith(".json")
        ):
            self.send_header("Cache-Control", "no-cache")
        self.send_header("X-Content-Type-Options", "nosniff")
        super().end_headers()


if __name__ == "__main__":
    if not (ROOT / "index.html").is_file():
        raise SystemExit(f"{ROOT}/index.html not found - run scripts/fetch-site.sh first")
    handler = functools.partial(Handler, directory=str(ROOT))
    with http.server.ThreadingHTTPServer(("0.0.0.0", PORT), handler) as httpd:
        print(f"CODECRAFT running at http://0.0.0.0:{PORT}/ (serving {ROOT})", flush=True)
        httpd.serve_forever()
