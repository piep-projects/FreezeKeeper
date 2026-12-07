# Änderungen und offene Fragen

Diese Übersicht beschreibt die Verbesserungen in der lokalen FreezeKeeper-Testinstanz. Die Bedienung steht auf den verlinkten Handbuchseiten. Dies ist weder ein Versionsprotokoll des Originalprojekts noch der Stand des produktiven Home Assistant Green.

## Umgesetzt bis zum 7. Dezember 2026

| Bereich | Verbesserung | Anleitung |
| --- | --- | --- |
| Gespeicherte Etiketten | Packungen können ohne Drucker gespeichert werden. Jede hat ein dauerhaftes PNG, eine Vorschau im Bestand und einen lokalen Direktlink. Langer Text im Kategoriefeld wird abgeschnitten. | [Etiketten](labels.md) |
| Drucken | Der direkte Brother-Druck bleibt sichtbar und zeigt ohne eingerichteten Drucker einen Hinweis. Für den normalen Ausdruck wird der Druckdialog des Browsers geöffnet; ausgewählte Etiketten können gemeinsam gedruckt werden. | [Etiketten](labels.md) |
| Bestand | Die Live-Suche nach Beschreibung, Spaltenfilter und Sortierung aktualisieren die Zeilen, ohne die gesamte Ansicht neu aufzubauen oder die Scrollposition zurückzusetzen. | [Bestand](inventory.md) |
| Spalten | Optionale Spalten werden für den jeweiligen Home-Assistant-Benutzer gespeichert. Checkbox und Beschreibung bleiben sichtbar. Das Spaltenmenü schließt sich bei einem Klick außerhalb oder mit Escape. | [Bestand](inventory.md) |
| Auswahl | Die Checkbox in der Kopfzeile wählt nur sichtbare, gefilterte Zeilen aus. Sie zeigt an, ob keiner, einige oder alle ausgewählt sind. Die Aktionen in der Fußleiste gelten für alle ausgewählten Packungen. | [Bestand](inventory.md) |
| Aktionen | Ein kleines einfarbiges Werkzeug-Symbol und ein Kontextmenü per Rechtsklick bieten dieselben Zeilenaktionen. Escape schließt Menüs und Etikettvorschau. | [Bestand](inventory.md) |
| Bearbeitung | Ausgewählte Packungen können gemeinsam bearbeitet werden. Ungültige Auswahlen werden vollständig abgelehnt. Änderungen an Kategorie oder Einfrierdatum berechnen das MHD neu; aktualisierte Etiketten erhalten eine neue URL. | [Bestand](inventory.md) |

## Getrenntes Experiment mit Etikettvorlagen

Helle und dunkle SVG-Vorlagen, eine Schriftauswahl im Browser und ein Prototyp mit `resvg_py` wurden außerhalb von FreezeKeeper ausprobiert. Sie haben weder den Pillow-Renderer ersetzt noch sind sie eine Benutzereinstellung. Der oben beschriebene Etikettablauf verwendet weiterhin gespeicherte PNGs. Vorlagen und technische Details stehen unter [Entwicklung](development.md#svg-vorlagen-als-experiment).

## Offene Entscheidungen und Prüfungen

- Entscheiden, ob sowohl die Werkzeug-Aktionen in der Zeile als auch das Kontextmenü bleiben sollen.
- Den QR-Code mit sofortiger Entnahme durch eine Produktseite mit Bestätigung ersetzen; dabei das Verhalten bereits gedruckter Etiketten klären.
- Entscheiden, ob SVG-Vorlagen und eigene Schriften Teil der Etiketterzeugung werden sollen. Derzeit sind sie nur ein Prototyp.
- Browser- und Brother-Druck mit echter Hardware sowie eine Mehrfachentnahme mit entbehrlichen Testeinträgen prüfen.
- Entscheiden, wann ältere PNG-Versionen entfernt werden dürfen, ohne gespeicherte Direktlinks zu beschädigen.

Die technischen Zusammenhänge stehen unter [Entwicklung](development.md); ausführliche Prüfergebnisse bleiben in der lokalen Projektübergabe. Auf dem produktiven Home Assistant Green sind diese Änderungen noch nicht installiert.
