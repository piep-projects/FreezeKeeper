# Etiketten und Drucken

## Erst speichern, später drucken

Mit **Speichern** werden Packungen auch ohne eingerichteten Drucker erfasst. FreezeKeeper speichert für jede Packung ein PNG-Etikett und zeigt im Bestand eine anklickbare Vorschau. **Etikett öffnen** zeigt das gespeicherte Bild. Bei einem einzelnen Etikett enthält die Vorschau außerdem einen Direktlink, den ein anderer Rechner im lokalen Netzwerk ohne Home-Assistant-Anmeldung öffnen kann. Escape schließt die Vorschau.

| Aktion | Ergebnis |
| --- | --- |
| **Direkt drucken** | Sendet das Etikett an den eingerichteten Brother-Drucker. Die Aktion bleibt ohne Drucker sichtbar und zeigt dann einen Einrichtungshinweis. |
| **Drucken** | Öffnet den normalen Druckdialog des Browsers für das gespeicherte Etikett. Mehrere ausgewählte Etiketten werden auf getrennten Druckseiten vorbereitet. |
| **Etikett öffnen** | Öffnet die Vorschau des gespeicherten PNGs, ohne zu drucken. |

Diese Aktionen sind über das Werkzeug-Symbol der Zeile, das Kontextmenü per Rechtsklick und die Fußleiste für ausgewählte Packungen erreichbar. Ein Ausdruck auf einem echten Drucker wurde in der lokalen Testinstanz noch nicht geprüft.

Wenn sich ein Eintrag ändert, erhält das neu erzeugte Etikett eine neue URL. So zeigt der Browser kein veraltetes Bild aus seinem Zwischenspeicher. Vorhandene PNGs und bereits gedruckte Etiketten bleiben erhalten.

Lange Kategorienamen werden innerhalb des Kategoriefelds auf dem gespeicherten Etikett abgeschnitten.

## Aktuelles QR-Verhalten

Der QR-Code enthält derzeit eine Webhook-URL, die beim Öffnen sofort eine Entnahme bucht. Wer den QR-Code lesen kann, kann diese Entnahme auslösen. Verwende die aktuellen Etikettlinks deshalb nur im vorgesehenen lokalen Netzwerk. Eine Produktseite mit ausdrücklicher Bestätigung der Entnahme ist geplant, aber noch nicht umgesetzt.

## Experiment mit SVG-Vorlagen

Die hellen und dunklen SVG-Vorlagen sowie die Seite zum Testen eigener Schriften sind getrennte Experimente. FreezeKeeper erzeugt die gespeicherten Etiketten weiterhin mit Pillow. Der hier beschriebene Ablauf hängt nicht von diesen Experimenten ab. Die [Entwicklerdokumentation](development.md#svg-vorlagen-als-experiment) zeigt beide Vorlagen und erklärt den Prototyp.
