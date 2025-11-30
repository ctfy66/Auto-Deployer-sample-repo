# Python Sample App for Auto-Deployer

This repository is a minimal Flask application you can use to exercise the Auto-Deployer workflow end-to-end.

## Project layout

```
.
├── app.py              # Flask entry point
├── requirements.txt    # Python dependencies
├── deploy.sh           # Simple deployment script to run on the target host
└── README.md
```

## Local test

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python app.py
```

Visit http://localhost:8000 and you should see the greeting.

## Deployment script

`deploy.sh` installs dependencies into `venv/` on the remote machine and launches Gunicorn bound to port 8000. Auto-Deployer can instruct the LLM to run this script, or it can cherry-pick its commands directly.

## How to publish

1. Create a new GitHub repository (e.g., `auto-deployer-sample-app`).
2. Copy these files into that repo:
   ```bash
   git init
   git add app.py requirements.txt deploy.sh README.md
   git commit -m "Initial sample app"
   git branch -M main
   git remote add origin git@github.com:YOUR_NAME/auto-deployer-sample-app.git
   git push -u origin main
   ```
3. Update your Auto-Deployer config/CLI command to point at the new repo URL.

## Suggested Auto-Deployer command

```bash
auto-deployer deploy \
  --repo https://github.com/YOUR_NAME/auto-deployer-sample-app.git \
  --host 203.0.113.10 \
  --user deploy \
  --auth-method password \
  --password yourpassword
```

(Replace the host/user/password with your server or use the defaults you configured earlier.)
