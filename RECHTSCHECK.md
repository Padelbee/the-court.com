# Rechtscheck the-court.com

Stand: 08.12.2026 (Punkte 1, 2 und 4 aktualisiert, übrige Punkte Stand 23.11.2026) · geprüft gegen den Leitfaden „Deine KI-Website – 10 Punkte“ (Stand 18.11.2026)

> Das ist keine Rechtsberatung, sondern eine technische Prüfung der Website gegen die Checkliste. Punkte mit „an Anwalt“ bitte in eine Beratung mitnehmen.

| # | Punkt | Status | Fundstelle / Nachweis |
|---|---|---|---|
| 1 | Impressum vollständig | **erfüllt** | `/impressum/` nach Vorlage der THE COURT GmbH (Stand 08.12.2026): Firma und Anschrift (Münchner Str. 15, Gebäude 44, 85774 Unterföhring), Vertretung durch beide Geschäftsführer, E-Mail und Telefon, Amtsgericht München HRB 314787, USt-IdNr. DE464043497, Hinweis zur Verbraucherstreitbeilegung, Verantwortlicher nach § 18 Abs. 2 MStV. Auf allen Seiten (DE, EN, 404) mit einem Klick im Footer erreichbar. Gilt ausdrücklich auch für `/en/`. |
| 2 | Datenschutzerklärung mit jedem Tool | **erfüllt, zwei Ergänzungen an Datenschutzbeauftragten** | `/datenschutz/` nach Vorlage der THE COURT GmbH (Stand 08.12.2026): Hosting bei Hetzner, Datenschutzbeauftragter PROLIANCE GmbH, Server-Log-Dateien, Anfragen per E-Mail und Telefon, Google Analytics. Von uns ergänzt, weil die Vorlage sie nicht enthält: Abschnitt „Cookies“ (aus der Padelbee-Fassung derselben Vorlage), „Einwilligung mit Cookie-Banner“ und „Google Tag Manager“. **Diese Ergänzungen bitte vom Datenschutzbeauftragten gegenlesen lassen. Bei jedem neuen Tool (Formular, Karte, Video-Einbettung, weiterer Tag im Tag Manager) muss die Erklärung ergänzt werden.** |
| 3 | Schriften vom eigenen Server | **erfüllt** | Inter und Caladea liegen unter `media/fonts/`. Keine Treffer für `fonts.googleapis.com` / `fonts.gstatic.com` in HTML, CSS und JS. |
| 4 | Cookie-Banner mit „Alles ablehnen“ | **erfüllt** | Eigener Banner in `media/site.js` und `media/site.en.js` (seit 08.12.2026): „Ablehnen“ und „Akzeptieren“ gleichwertig, kein vorausgewähltes Häkchen. Vor der Einwilligung und nach Ablehnung wird nichts von Google geladen und kein Cookie gesetzt. Erst nach „Akzeptieren“ lädt der Google Tag Manager (Container GTM-M3XWTNVH) und darüber Google Analytics. Die Auswahl liegt im Local Storage (`tc_consent`), Widerruf jederzeit über „Cookie-Einstellungen“ im Footer und in der Datenschutzerklärung. **Im Tag Manager dürfen nur Tags laufen, die in der Datenschutzerklärung stehen (derzeit Google Analytics).** |
| 5 | Uploads privat | **nicht relevant** | Es gibt keine Upload-Funktion und kein Formular. Alle Dateien unter `media/` sind bewusst öffentliche Website-Inhalte. |
| 6 | Barrierefrei beim Online-Verkauf | **nicht verpflichtend, trotzdem erfüllt** | Das BFSG greift nicht, weil es keinen Online-Verkauf und keine Buchung für Verbraucher gibt (Angebot ausschließlich für Unternehmen, Vereine, öffentliche Hand). Trotzdem gilt: alle Bilder haben Alt-Texte (62 Seiten geprüft), Lighthouse „Barrierefreiheit“ 100 auf den gemessenen Seiten, Menüs, FAQ (`<details>`) und Buttons sind per Tastatur bedienbar. |
| 7 | Bilder nur mit Lizenz | **erfüllt** (Angaben der Geschäftsführung) | Bildnachweise im Impressum: eigene Fotos (Startseite, Rafa Nadal Padel Tour), Projektfotos eigene bzw. von den Betreibern freigegeben, Hersteller- und Produktbilder (Padel Factory, 100% Padel, Padel Concept, Sportogo, Pure Vending, Zuply), Hallenfotos Haltec, Partnerlogos mit Freigabe. Herstellerbilder sind auf `/courts/` zusätzlich als „Herstellerreferenzen, keine Projekte von THE COURT“ gekennzeichnet. **Die Freigaben von Herstellern, Betreibern und Partnern solltet ihr schriftlich ablegen.** |
| 8 | Keine erfundenen Bewertungen | **erfüllt** | Keine Sterne, Kundenstimmen oder Bewertungen auf der Seite, kein `aggregateRating` im JSON-LD. Alle Zahlen und Referenzen stammen aus euren Angaben. |
| 9 | Widerrufsbelehrung und Widerrufsbutton | **nicht relevant** | Kein Online-Verkauf an Verbraucher. Preise sind Richtpreise, Verträge entstehen über ein schriftliches Angebot. |
| 10 | Kündigungsbutton bei Abos | **nicht relevant** | Keine online abschließbaren Abos oder Dauerschuldverhältnisse für Verbraucher. Die monatlichen Grundgebühren der Automaten werden B2B über Angebot und Vertrag vereinbart. |

## An Anwalt (zur Absicherung)

- Formulierung der Partnerschaft „Offizieller Padel-Infrastrukturpartner des Bayerischen Tennis-Verbands“ (Werbeaussage, Wortlaut mit dem BTV abstimmen).
- Herstellerangaben wie Garantiezeiten und Windlasten sind mit „lt. Hersteller“ gekennzeichnet. Bitte prüfen, ob das als Abgrenzung reicht.
- Englische Seiten verweisen auf das deutsche Impressum und die deutsche Datenschutzerklärung. Bitte prüfen, ob für eure Zielgruppen eine englische Fassung gewünscht ist.

## Bei Änderungen erneut prüfen

Diese Checkliste gilt für den aktuellen Stand. Neu prüfen, sobald dazukommt: Kontaktformular, Newsletter, Statistik/Tracking, eingebettete Karten oder Videos (Google Maps, YouTube, Instagram), Online-Buchung oder Online-Shop.
