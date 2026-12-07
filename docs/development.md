# Entwicklung

## Etiketten und Vorschau

### Bitmap/PNG

Für jede Packung wird ein PNG-Etikett gespeichert. Die Vorschau und der normale Druckdialog des Browsers verwenden dieses gespeicherte Bild. Nach einer Änderung der Packung entsteht ein neues Etikett mit einem neuen Link; ältere Etiketten bleiben erreichbar.

### Pillow

Pillow zeichnet das Etikett als Bild mit Rahmen, Text, Datumsfeldern und QR-Code; die Höhe des Bildes passt sich daran an. Für den Druck wird das Bild mit derselben Zeichenroutine erzeugt und anschließend in Druckerdaten umgewandelt.

### Vorschau in der Bestandsliste

Die Spalte **Etikett** zeigt eine kleine Vorschau des PNGs. Ein Klick öffnet das Etikett in voller Größe. Fehlt ein gespeichertes Etikett, erscheint an seiner Stelle ein Strich. Auf dem [Bestands-Screenshot](images/inventory-selection.jpg) sind die kleinen Vorschaubilder zu sehen.

## SVG

### Templates

Ein SVG-Template trennt Gestaltung und Daten. Die [Demo](labels.md#svg-etiketten-ausprobieren) ersetzt Text in Elementen mit den IDs `entry-id`, `name`, `frozen-date`, `portions`, `category` und `mhd`. Die Ausrichtung legt das SVG fest, zum Beispiel mit `text-anchor="end"` für rechtsbündigen Text.

#### Beispiele

[Normal](prototypes/label-normal.svg) · [Dunkel](prototypes/label-dark.svg) · [Klein](prototypes/label-small.svg)

## Bestandsansicht

### Suche, Spalten und Auswahl

Die Suche filtert beim Tippen nach der Beschreibung. Spaltenfilter und Sortierung wirken auf dieselbe Liste. Optionale Spalten lassen sich pro Benutzer ausblenden. Die Checkbox oben wählt nur die gerade sichtbaren Treffer aus oder ab. Die Fußleiste bezieht sich weiterhin auf alle *ausgewählten* Packungen, auch auf später ausgeblendete.

### Aktionen und Mehrfachbearbeitung

Ein Werkzeug-Symbol am Zeilenende und ein Rechtsklick öffnen dieselben Aktionen.

- Für mehrere ausgewählte Packungen bietet die Fußleiste gemeinsames Bearbeiten an. Nur ausgefüllte Felder werden geändert.
- Bei einer neuen Kategorie oder einem neuen Einfrierdatum werden die MHD-Daten neu berechnet. Die [Anleitung mit Screenshots](inventory.md) zeigt den Ablauf.
