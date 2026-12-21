
#!/usr/bin/env bash

set -Eeuo pipefail

APP_DIR="/opt/django-task-manager"

echo "===== DJANGO DEPLOYMENT STARTED ====="

cd "$APP_DIR"

# Load production environment
set -a
source /etc/django-task-manager.env
set +a

# Activate existing virtual environment
# source "$APP_DIR/venv/bin/activate"

echo "Installing dependencies..."
python -m pip install --no-input -r requirements.txt

echo "Checking Django configuration..."
python manage.py check

echo "Applying migrations..."
python manage.py migrate --noinput

echo "Collecting static files..."
python manage.py collectstatic --noinput

echo "Restarting Gunicorn..."
sudo -n /usr/bin/systemctl restart gunicorn

echo "Verifying Gunicorn..."
sudo -n /usr/bin/systemctl is-active --quiet gunicorn

echo "===== DJANGO DEPLOYMENT COMPLETED ====="
