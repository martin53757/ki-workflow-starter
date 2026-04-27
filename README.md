# KI-Workflow Starter Kit

Dieses Repository dient als Basis-Blueprint für neue Python-Projekte, die für die Zusammenarbeit mit KI-Entwicklern optimiert sind.

## Inhalt
- `agents.md`: Spezielle Instruktionen für KI-Assistenten (Deutsch, Commit-Regeln, Sicherheit).
- `run_ci.sh`: Lokales Skript zur Qualitätssicherung (Ruff, Bandit, Pytest).
- `pyproject.toml`: Vorkonfigurierte Ruff-Regeln für sauberen Code.
- `.github/workflows/ci.yml`: Automatisierte CI-Pipeline für GitHub.
- `Dockerfile` & `docker-compose.yml`: Standardisierte Container-Umgebung.

## Erste Schritte

1. **Projekt anpassen**:
   - Suche in `agents.md` nach `[PROJEKTNAME]` und `[PORT]` und ersetze diese Werte.
   - Passe in `run_ci.sh` den Pfad `app_folder/` an dein Projekt-Verzeichnis an.
   - Aktualisiere die `pyproject.toml` (z.B. `target-version`).

2. **Lokal ausführen**:
   ```bash
   chmod +x run_ci.sh
   ./run_ci.sh
   ```

3. **KI-Briefing**:
   Wenn du ein neues Projekt mit einem KI-Agenten startest, verweise ihn als Erstes auf die `agents.md`:
   *"Bitte beachte die Richtlinien in @agents.md für dieses Projekt."*

## Empfohlener Workflow
1. Änderungen lokal implementieren.
2. `./run_ci.sh` ausführen und alle Fehler beheben.
3. Commit-Message von der KI vorschlagen lassen (basierend auf den Regeln in `agents.md`).
4. Commit erst nach erfolgreichem CI-Lauf und Freigabe ausführen.

## Abhängigkeiten verwalten (pip-tools)
Dieses Projekt nutzt `pip-tools`, um Abhängigkeiten sauber zu trennen.
1. Änderungen in `requirements.in` oder `dev-requirements.in` vornehmen.
2. Dateien kompilieren:
   ```bash
   pip-compile requirements.in
   pip-compile dev-requirements.in
   ```
3. Installieren:
   ```bash
   pip install -r dev-requirements.txt
   ```
