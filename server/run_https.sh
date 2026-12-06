#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [ ! -x .venv/bin/python ]; then
  python3 -m venv .venv
fi
if ! .venv/bin/python -c "import flask, jwt; from cryptography.x509 import Certificate; assert hasattr(Certificate, 'not_valid_after_utc')" 2>/dev/null; then
  .venv/bin/python -m pip install -r requirements.txt
fi
if [ "$#" -gt 0 ]; then
  .venv/bin/python generate_cert.py --ip "$1" --ensure
  echo "Open on Aurora: https://$1:${TASKS_PORT:-8443}/docs"
fi
if [ ! -f "${TASKS_TLS_CERT:-certs/local-server.crt}" ] || [ ! -f "${TASKS_TLS_KEY:-certs/local-server.key}" ]; then
  echo 'Generate certificate: bash run_https.sh YOUR_PC_IP'
  exit 1
fi
exec .venv/bin/python app.py
