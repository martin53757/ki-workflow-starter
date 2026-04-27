#!/bin/bash
# run_ci.sh - Lokale Simulation der CI-Pipeline

echo "--- 1. Ruff Format Check ---"
ruff format --check .
if [ $? -ne 0 ]; then
    echo "❌ Ruff Format Check fehlgeschlagen! Führe 'ruff format .' aus."
    exit 1
fi

echo "--- 2. Ruff Lint Check ---"
ruff check .
if [ $? -ne 0 ]; then
    echo "❌ Ruff Lint Check fehlgeschlagen!"
    exit 1
fi

echo "--- 3. Bandit Security Check ---"
# Passe den Pfad 'app_folder/' an dein Projekt an
bandit -r app_folder/ -x '**/tests/**'
if [ $? -ne 0 ]; then
    echo "❌ Bandit Security Check fehlgeschlagen!"
    exit 1
fi

echo "--- 4. Tests ---"
pytest
if [ $? -ne 0 ]; then
    echo "❌ Tests fehlgeschlagen!"
    exit 1
fi

echo "✅ Alle CI-Checks erfolgreich bestanden!"
