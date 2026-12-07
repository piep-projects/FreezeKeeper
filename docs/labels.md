# Etiketten und Drucken

## Erst speichern, später drucken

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

## Aktuelles QR-Verhalten

Der QR-Code auf gespeicherten FreezeKeeper-Etiketten enthält derzeit eine Webhook-URL, die beim Öffnen sofort eine Entnahme bucht. Wer den QR-Code lesen kann, kann diese Entnahme auslösen. Verwende die aktuellen Etikettlinks deshalb nur im vorgesehenen lokalen Netzwerk. Eine Produktseite mit ausdrücklicher Bestätigung der Entnahme ist geplant, aber noch nicht umgesetzt.
