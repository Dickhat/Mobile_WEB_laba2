#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
: "${SWAGGER_UI_VERSION:=5.17.14}"
export SWAGGER_UI_VERSION
if [ ! -x .venv/bin/python ]; then
  python3 -m venv .venv
fi
if ! .venv/bin/python -c "import flask, jwt, cryptography" 2>/dev/null; then
  .venv/bin/python -m pip install -r requirements.txt
fi
if [ ! -f certs/server.crt ] || [ ! -f certs/server.key ]; then
  echo 'Generate certificate first: .venv/bin/python generate_cert.py --ip YOUR_PC_IP'
  exit 1
fi
exec .venv/bin/python app.py
