# Etiketten und Drucken

## Etiketten speichern und drucken

FreezeKeeper speichert für jeden Eintrag ein PNG-Etikett und zeigt im Bestand eine anklickbare Vorschau. **Etikett öffnen** zeigt das gespeicherte Bild. Bei einem einzelnen Etikett enthält die Vorschau außerdem einen Direktlink, den ein anderer Rechner öffnen kann. Escape schließt die Vorschau.

| Aktion | Ergebnis |
| --- | --- |
| **Direkt drucken** | Sendet das Etikett an den eingerichteten (Brother)-Drucker. |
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

## Möglicher Ablauf mit SVG-Vorlagen

Eine SVG-Vorlage könnte zusammen mit den Daten eines Eintrags an ein Python-Skript oder Home Assistant übergeben werden, auch über eine CLI. Python befüllt die Vorlage und rendert sie mit `resvg-py` in der benötigten PNG-Größe. Anschließend könnte das Etikett gespeichert, direkt gedruckt oder für einen Etikettenbogen in ein PDF gesetzt werden. Dafür wäre kein Browser erforderlich.

Eigene Schriften, etwa von Google Fonts, könnten als lokale TTF- oder OTF-Dateien über `font_files` an `resvg-py` übergeben werden. Einen Font-Upload gibt es bisher nur auf der Testseite. FreezeKeeper bietet noch keinen Upload für Vorlagen oder Schriften.

> Aktuelles QR-Verhalten
> Der QR-Code auf gespeicherten FreezeKeeper-Etiketten enthält derzeit eine Webhook-URL, die beim Öffnen sofort eine Entnahme bucht.
