# THE COURT by Padelbee – Website

Statische Website, keine Build-Schritte. Jede Seite ist ein eigener Ordner mit index.html:

- `/` Start · `/courts/` · `/automaten/` · `/referenzen/` · `/blog/` (+ `/blog/<artikel>/`) · `/impressum/` · `/datenschutz/`
- `media/` Bilder, Videos, Schriften (lokal, keine Google Fonts)
- `robots.txt`, `sitemap.xml`, `404.html`

Veröffentlichung: Ein Push auf `main` baut automatisch ein Image (GitHub Action) und geht auf die Vorschau thecourtdev.devvibe.io. Livegang auf the-court.com per `git push origin main:live`. GitHub Pages (Branch `main`, `/ (root)`, Custom domain `the-court.com`) bleibt bis zur DNS-Umstellung parallel aktiv.
