# Etiketten und Drucken

## Etiketten speichern und drucken

FreezeKeeper speichert für jeden Eintrag ein PNG-Etikett und zeigt im Bestand eine anklickbare Vorschau. **Etikett öffnen** zeigt das gespeicherte Bild. Bei einem einzelnen Etikett enthält die Vorschau außerdem einen Direktlink, den ein anderer Rechner öffnen kann. Escape schließt die Vorschau.

| Aktion | Ergebnis |
| --- | --- |
| **Direkt drucken** | Sendet das Etikett an den eingerichteten Brother-Drucker. Ohne eingerichteten Drucker erscheint ein Hinweis. |
| **Drucken** | Öffnet den normalen Druckdialog des Browsers für das gespeicherte Etikett. Mehrere ausgewählte Etiketten werden auf getrennten Druckseiten vorbereitet. |
| **Etikett öffnen** | Öffnet die Vorschau des gespeicherten PNGs. |

Diese Aktionen sind über das Werkzeug-Symbol der Zeile, das Kontextmenü per Rechtsklick und die Fußleiste erreichbar.

Wenn sich ein Eintrag ändert, erhält das neu erzeugte Etikett eine neue URL. So zeigt der Browser kein veraltetes Bild aus seinem Zwischenspeicher. Vorhandene PNGs und bereits gedruckte Etiketten bleiben erhalten.

Lange Texte werden innerhalb der Felder auf dem gespeicherten Etikett abgeschnitten.

## SVG-Etiketten ausprobieren

Ändere die Etikettdaten oder lade über **Vorlage → Eigene…** eine SVG-Datei. Der QR-Code öffnet die Demo mit den eingegebenen Werten.

<fk-label-demo></fk-label-demo>
<script src="../demo/qrcodegen.js" defer></script>
<script src="../demo/label-demo.js?v=keyboard-1" defer></script>

<a href="../demo/" target="_blank" rel="noopener">Demo in einem eigenen Tab öffnen</a>

## SVG-Vorlagen als nächster Schritt

Eine SVG-Vorlage legt Aussehen und Größe des Etiketts fest. Ein Python-Skript oder Home Assistant könnte die Vorlage mit Eintragsdaten befüllen und mit `resvg-py` in der benötigten PNG-Größe rendern. Derselbe Renderer würde Vorschau und Druckbild erzeugen; ein Browser wäre dafür nicht nötig. Vorlagen und Daten könnten auch über eine CLI übergeben werden.

Das PNG ließe sich speichern, im Browser drucken oder über `brother-ql` direkt an einen Brother-Drucker senden. Für Etikettenbögen müssten mehrere Etiketten zusätzlich auf einer PDF-Seite angeordnet werden; `resvg-py` erstellt den Bogen nicht selbst. Andere Druckwege, etwa IPP, sind noch offen.

Eigene Schriften, etwa von Google Fonts, könnten als lokale TTF- oder OTF-Dateien über `font_files` an `resvg-py` übergeben werden. Einen Font-Upload gibt es bisher nur auf der Testseite. FreezeKeeper bietet noch keinen Upload für Vorlagen oder Schriften. Der SVG-Druckweg ist noch ein Entwurf; die gespeicherten Etiketten werden derzeit mit Pillow erzeugt.

> Aktuelles QR-Verhalten
> Der QR-Code auf gespeicherten FreezeKeeper-Etiketten enthält derzeit eine Webhook-URL, die beim Öffnen sofort eine Entnahme bucht.

Die geplante Trennung von interner ID und Etikettcode steht im [Datenmodell](data-model.md).
