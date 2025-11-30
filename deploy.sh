#!/usr/bin/env bash
set -euo pipefail

python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
nohup gunicorn -b 0.0.0.0:8000 app:app > /tmp/python-sample-app.log 2>&1 &
echo "Sample app started on port 8000"
