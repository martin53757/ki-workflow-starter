#!/bin/bash
# entrypoint.sh - Wird beim Start des Containers ausgeführt

# Beende das Skript sofort, wenn ein Befehl fehlschlägt
set -e

# Beispiel: Datenbank-Migrationen automatisch ausführen
# echo "Applying database migrations..."
# python manage.py migrate --noinput

# Beispiel: Statische Dateien sammeln
# echo "Collecting static files..."
# python manage.py collectstatic --noinput

# Führt den Befehl aus, der im Dockerfile als CMD angegeben wurde
exec "$@"
