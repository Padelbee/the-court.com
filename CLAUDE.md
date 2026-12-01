# THE COURT Website: Hinweise für Claude

Statische Website (HTML, CSS, Medien), kein Build-Schritt. Jede Seite ist ein Ordner mit `index.html`.

## Veröffentlichen

Es gibt zwei Zweige, beide werden automatisch ausgerollt (GitHub Action baut ein Image, der devvibe-Cluster holt es ab):

| Zweig  | Ziel                                   | Dauer nach dem Push |
|--------|----------------------------------------|---------------------|
| `main` | Vorschau https://thecourtdev.devvibe.io | ca. 2 bis 5 Minuten |
| `live` | https://the-court.com                   | ca. 2 bis 5 Minuten |

Ablauf:
1. Änderungen auf `main` committen und pushen: `git push origin main`
2. Vorschau prüfen: https://thecourtdev.devvibe.io (bei Bedarf hart neu laden, Cmd+Shift+R)
3. Wenn alles passt, live bringen: `git push origin main:live`
4. Kontrolle: Reiter "Actions" im GitHub-Repo, der Lauf "Build & Push Image" muss grün sein.

Regeln:
- Nie direkt auf `live` committen und nie `--force` pushen. `live` bekommt immer den geprüften Stand von `main`.
- Zurück auf einen älteren Stand: den Fehler auf `main` rückgängig machen (`git revert`), pushen, prüfen, dann wieder `git push origin main:live`.
- Dateien `Dockerfile`, `nginx/`, `.github/` und `.dockerignore` nicht ändern, sie steuern das Ausrollen (Betreuung: devvibe).
- Die Seite ist vorerst für Suchmaschinen gesperrt (noindex). Die Freischaltung macht devvibe auf Zuruf.
