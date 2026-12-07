# Entwicklung

FreezeKeeper verwendet derzeit Bitmap-Etiketten. SVG-Vorlagen sind ein eigenständiger Entwurf für einen möglichen weiteren Weg. Diese Seite beschreibt die beiden Ansätze und die Ergänzungen der Bestandsansicht.

## Etiketten und Vorschau

### Bitmap/PNG

Für jede Packung wird ein PNG-Etikett gespeichert. Die Vorschau und der normale Druckdialog des Browsers verwenden dieses gespeicherte Bild. Nach einer Änderung der Packung entsteht ein neues Etikett mit einem neuen Link; ältere Etiketten bleiben erreichbar.

### Pillow

Pillow zeichnet das Etikett als Bild mit Rahmen, Text, Datumsfeldern und QR-Code; die Höhe des Bildes passt sich daran an. Für den Druck wird das Bild mit derselben Zeichenroutine erzeugt und anschließend in Druckerdaten umgewandelt.

### Vorschau in der Bestandsliste

Die Spalte **Etikett** zeigt eine kleine Vorschau des PNGs. Ein Klick öffnet das Etikett in voller Größe. Fehlt ein gespeichertes Etikett, erscheint an seiner Stelle ein Strich. Auf dem [Bestands-Screenshot](images/inventory-selection.jpg) sind die kleinen Vorschaubilder zu sehen.

## SVG

### Templates

Eine andere Möglichkeit, Etiketten zu erzeugen, könnte SVG sein. Dabei trennt ein SVG-Template Gestaltung und Daten. SVG-Templates können mit einem beliebigen SVG-Editor gestaltet werden.
Textfelder wie `name`, `category` oder `mhd` haben eine feste ID; beim Erzeugen des Etiketts wird ihr Text durch die Werte der Packung ersetzt.
SVG-Templates haben den Vorteil, dass sie auflösungsunabhängig sind und in beliebigen Größen angelegt werden können.

#### Beispiele

**Normal** verwendet einen hellen Hintergrund; **Dunkel** einen dunklen Verlauf mit weißer Schrift. **Klein** enthält nur ID, Beschreibung, Einfrierdatum und Portionen. „QR später“ ist in den großen Vorlagen ein Platzhalter und kein funktionsfähiger Code.

[Normal als SVG öffnen](prototypes/label-normal.svg) · [Dunkel als SVG öffnen](prototypes/label-dark.svg) · [Klein als SVG öffnen](prototypes/label-small.svg)

![Helles SVG-Etikett](prototypes/label-normal.svg)

![Dunkles SVG-Etikett](prototypes/label-dark.svg)

![Kleines SVG-Etikett](prototypes/label-small.svg)

### Schriften und PNG-Erzeugung

Mit einem passenden Renderer kann die Schriftart in Templates durch eigene TTF-, OTF-, WOFF- oder WOFF2-Schriften angepasst werden.

> Die SVGs sind **noch nicht** Teil der FreezeKeeper-Etiketterzeugung.

## Bestandsansicht

### Suche, Spalten und Auswahl

Die Suche filtert beim Tippen nach der Beschreibung. Spaltenfilter und Sortierung wirken auf dieselbe Liste. Optionale Spalten lassen sich pro Benutzer ausblenden. Die Checkbox oben wählt nur die gerade sichtbaren Treffer aus oder ab. Die Fußleiste bezieht sich weiterhin auf alle *ausgewählten* Packungen, auch auf später ausgeblendete.

### Aktionen und Mehrfachbearbeitung

Ein Werkzeug-Symbol am Zeilenende und ein Rechtsklick öffnen dieselben Aktionen.

- Für mehrere ausgewählte Packungen bietet die Fußleiste gemeinsames Bearbeiten an. Nur ausgefüllte Felder werden geändert.
- Bei einer neuen Kategorie oder einem neuen Einfrierdatum werden die MHD-Daten neu berechnet. Die [Anleitung mit Screenshots](inventory.md) zeigt den Ablauf.
