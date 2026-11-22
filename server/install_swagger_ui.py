"""Install a specific Swagger UI distribution on the LAN server for offline browsers.

Example: python install_swagger_ui.py --version 5.17.14
Downloads static assets from jsDelivr once; then /docs serves assets locally.
"""
from pathlib import Path
from urllib.request import urlopen, Request
import argparse
import re
import sys

ROOT = Path(__file__).resolve().parent
FILES = ("swagger-ui-bundle.js", "swagger-ui-standalone-preset.js", "swagger-ui.css")

parser = argparse.ArgumentParser()
parser.add_argument("--version", required=True, help="Published swagger-ui-dist version (example 5.17.14)")

args = parser.parse_args()
version = args.version

if not re.fullmatch(r"\d+(?:\.\d+){0,2}", version): parser.error("Use a version like 5.17.14 or 5")

folder = ROOT / "swagger_assets" / version
folder.mkdir(parents=True, exist_ok=True)

for name in FILES:
    url = f"https://cdn.jsdelivr.net/npm/swagger-ui-dist@{version}/{name}"
    print(f"Downloading {name} from {url}")
    
    req = Request(url, headers={"User-Agent": "AuroraLab2-SwaggerUI-Installer/1.0"})
    
    try:
        with urlopen(req, timeout=30) as resp: content = resp.read()
    except Exception as exc:
        sys.exit(f"Download failed: {exc}\nCheck the version and Internet access.")
    
    if not content: sys.exit(f"Empty file downloaded: {name}")
    
    (folder / name).write_bytes(content)

print(f"Ready: {folder}")
print("Set SWAGGER_UI_VERSION to", version, "and reopen /docs")
