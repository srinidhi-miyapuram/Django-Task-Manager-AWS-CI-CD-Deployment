
#!/usr/bin/env bash

set -Eeuo pipefail

APP_DIR="/opt/django-task-manager"

echo "===== DJANGO DEPLOYMENT STARTED ====="

cd "$APP_DIR"

# Load production environment
set -a
source django-task-manager.env
set +a

# Activate existing virtual environment
source "$APP_DIR/.venv/bin/activate"

echo "Installing dependencies..."
python3 -m pip install --no-input -r requirements.txt

echo "Checking Django configuration..."
python3 manage.py check

echo "Applying migrations..."
python3 manage.py migrate --noinput

echo "Collecting static files..."
python3 manage.py collectstatic --noinput

echo "Restarting Gunicorn..."
sudo -n /usr/bin/systemctl restart gunicorn.service

echo "Verifying Gunicorn..."
sudo -n /usr/bin/systemctl is-active --quiet gunicorn.service

echo "===== DJANGO DEPLOYMENT COMPLETED ====="
