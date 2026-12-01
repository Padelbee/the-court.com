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

## Technische Regeln (SEO, strukturierte Daten, Sitemap)

Diese Regeln gelten bei jeder neuen oder geänderten Seite. Vor dem Push auf `main` alles prüfen.

### Seitenkopf (jede Seite)
- Genau ein `<title>` (höchstens ca. 60 Zeichen) und eine `<meta name="description">` (ca. 120 bis 160 Zeichen), beide eindeutig je Seite.
- `<link rel="canonical">` mit der absoluten URL `https://the-court.com/...` und abschließendem `/`.
- Sprachversionen: `<link rel="alternate" hreflang="de">`, `hreflang="en"` und `hreflang="x-default"` (zeigt auf die deutsche Seite). Deutsch und Englisch verweisen immer gegenseitig aufeinander.
- `<meta name="robots" content="index,follow,max-image-preview:large">` stehen lassen. Die Sperre für Suchmaschinen kommt derzeit vom Server (Header), nicht aus dem HTML.
- Open Graph (`og:title`, `og:description`, `og:image`, `og:url`) passend zur Seite.
- Genau eine `<h1>` je Seite, danach `h2`/`h3` ohne Sprünge.
- Bilder mit `alt`-Text, `width` und `height`; Bilder unterhalb des sichtbaren Bereichs mit `loading="lazy"`.

### Strukturierte Daten (JSON-LD)
- Immer als `<script type="application/ld+json">` im `<head>`, gültiges JSON, Werte in der Sprache der Seite.
- Feste IDs wiederverwenden, nicht neu erfinden: Organisation `https://the-court.com/#org`, Website `https://the-court.com/#website`, Personen `https://the-court.com/#person-...`, Leistungen `https://the-court.com/#service-...`. Englische Seiten verweisen auf dieselben IDs.
- Je Seitentyp:
  - Startseite: `Organization`, `WebSite`, `WebPage`, `Service`, `FAQPage` (nur wenn die Fragen sichtbar auf der Seite stehen).
  - Blogartikel: `BlogPosting` mit `headline`, `description`, `image`, `datePublished`, `dateModified`, `author` (Person), `publisher` (`#org`), `mainEntityOfPage`, dazu `BreadcrumbList`.
  - Blog-Übersicht: `Blog` mit den Artikeln als `BlogPosting`-Liste.
  - Produkte (Automaten): `Product` mit `Brand` und `Offer`; Preise nur, wenn sie sichtbar auf der Seite stehen.
  - Unterseiten allgemein: `WebPage` plus `BreadcrumbList`.
- Inhalte im JSON-LD müssen sichtbar auf der Seite stehen (keine versteckten Fragen, Bewertungen oder Preise).
- `dateModified` bei jeder inhaltlichen Änderung auf das aktuelle Datum setzen.
- Prüfen: https://validator.schema.org und Google Rich Results Test (https://search.google.com/test/rich-results) mit der Vorschau-URL.

### Sitemap (`sitemap.xml`)
- Jede öffentliche Seite steht genau einmal drin, deutsch und englisch als eigene `<url>`, jeweils mit den drei `xhtml:link`-Einträgen (de, en, x-default) wie die bestehenden Einträge.
- `<loc>` absolut mit `https://the-court.com/` und abschließendem `/`, identisch mit dem canonical der Seite.
- `<lastmod>` im Format `JJJJ-MM-TT`; bei jeder inhaltlichen Änderung an der Seite aktualisieren.
- `priority`: Startseite 1.0, Hauptseiten 0.8, Blogartikel 0.6.
- Neue Seite: Eintrag hinzufügen. Gelöschte oder umbenannte Seite: Eintrag entfernen bzw. ändern und devvibe Bescheid geben, damit die alte Adresse weitergeleitet wird.
- Nicht in die Sitemap: 404-Seite, Dateien unter `media/`.
- `robots.txt` verweist auf die Sitemap; nicht ändern.

### Weitere Dateien
- `llms.txt` (Kurzfassung) und `llms-full.txt` (Volltext) bei neuen oder wesentlich geänderten Seiten mitpflegen.
- Interne Links immer relativ mit abschließendem `/` (z. B. `/courts/`), nie auf `padelbee.github.io` oder `thecourtdev.devvibe.io`.

### Kurzcheck vor jedem Push
1. Neue/geänderte Seite: title, description, canonical, hreflang, h1, JSON-LD vorhanden?
2. `sitemap.xml` ergänzt bzw. `lastmod` aktualisiert?
3. JSON-LD gültig (z. B. `python3 -c "import json,sys; json.loads(sys.stdin.read())"` auf den Skriptinhalt)?
4. Nach dem Push in der Vorschau prüfen, dann erst live.
