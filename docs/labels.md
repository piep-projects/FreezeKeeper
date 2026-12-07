# Etiketten und Drucken

## Erst speichern, später drucken

Mit **Speichern** werden Packungen auch ohne eingerichteten Drucker erfasst. FreezeKeeper speichert für jede Packung ein PNG-Etikett und zeigt im Bestand eine anklickbare Vorschau. **Etikett öffnen** zeigt das gespeicherte Bild. Bei einem einzelnen Etikett enthält die Vorschau außerdem einen Direktlink, den ein anderer Rechner im lokalen Netzwerk ohne Home-Assistant-Anmeldung öffnen kann. Escape schließt die Vorschau.

| Aktion | Ergebnis |
| --- | --- |
| **Direkt drucken** | Sendet das Etikett an den eingerichteten Brother-Drucker. Die Aktion bleibt ohne Drucker sichtbar und zeigt dann einen Einrichtungshinweis. |
| **Drucken** | Öffnet den normalen Druckdialog des Browsers für das gespeicherte Etikett. Mehrere ausgewählte Etiketten werden auf getrennten Druckseiten vorbereitet. |
| **Etikett öffnen** | Öffnet die Vorschau des gespeicherten PNGs, ohne zu drucken. |

Diese Aktionen sind über das Werkzeug-Symbol der Zeile, das Kontextmenü per Rechtsklick und die Fußleiste für ausgewählte Packungen erreichbar.

Wenn sich ein Eintrag ändert, erhält das neu erzeugte Etikett eine neue URL. So zeigt der Browser kein veraltetes Bild aus seinem Zwischenspeicher. Vorhandene PNGs und bereits gedruckte Etiketten bleiben erhalten.

Lange Kategorienamen werden innerhalb des Kategoriefelds auf dem gespeicherten Etikett abgeschnitten.

## SVG-Etiketten ausprobieren

In der Live-Demo kannst du die Etikettdaten ändern, zwischen **Normal**, **Dunkel** und **Klein** wechseln oder über **Vorlage → Eigene…** eine SVG-Datei laden. **Klein** zeigt ID und Beschreibung in einer Zeile, darunter Einfrierdatum und Portionen. Bei eigenen SVGs werden Textfelder mit den IDs `entry-id`, `name`, `frozen-date`, `portions`, `category` und `mhd` aktualisiert; die Beispielwerte aus der Demo werden auch ohne IDs erkannt. Eigene Schriftdateien kannst du mit den mitgelieferten Vorlagen testen. Die Änderungen bleiben im Browser und werden nicht in FreezeKeeper gespeichert. Die SVG-Vorlagen sind ein Entwurf; FreezeKeeper erzeugt seine Etiketten derzeit als PNG.

<iframe src="../demo/?v=2" title="Live-Demo der SVG-Etiketten" style="width:100%;height:900px;border:1px solid #adb5bd;border-radius:8px"></iframe>

<a href="../demo/?v=2" target="_blank" rel="noopener">Demo in einem eigenen Tab öffnen</a>

## Aktuelles QR-Verhalten

Der QR-Code enthält derzeit eine Webhook-URL, die beim Öffnen sofort eine Entnahme bucht. Wer den QR-Code lesen kann, kann diese Entnahme auslösen. Verwende die aktuellen Etikettlinks deshalb nur im vorgesehenen lokalen Netzwerk. Eine Produktseite mit ausdrücklicher Bestätigung der Entnahme ist geplant, aber noch nicht umgesetzt.
