# Entwicklung

FreezeKeeper verwendet derzeit Bitmap-Etiketten. SVG-Vorlagen sind ein eigenständiger Entwurf für einen möglichen weiteren Weg. Diese Seite beschreibt die beiden Ansätze und die Ergänzungen der Bestandsansicht. Die [Bedienung](inventory.md) und die [Druckaktionen](labels.md) stehen im Handbuch.

## Etiketten und Vorschau

### Bitmap/PNG

Für jede Packung wird ein PNG-Etikett gespeichert. Es ist auch dann vorhanden, wenn kein Drucker eingerichtet oder der Drucker gerade nicht erreichbar ist. Die Vorschau und der normale Druckdialog des Browsers verwenden dieses gespeicherte Bild. Nach einer Änderung der Packung entsteht ein neues Etikett mit einem neuen Link; ältere Etiketten bleiben erreichbar.

### Pillow

Pillow zeichnet das Etikett als Bild: Rahmen, Text, Datumsfelder und QR-Code werden auf einer Pixel-Fläche angeordnet. Die Beschreibung kann mehrere Zeilen belegen; die Höhe des Bildes passt sich daran an. Der Kategoriename wird innerhalb seiner Tabellenzelle abgeschnitten, falls er zu lang ist. Für den direkten Brother-Druck wird das Bild mit derselben Zeichenroutine erzeugt und anschließend in Druckerdaten umgewandelt.

Dieser Weg funktioniert ohne SVG-Renderer. Für ein anderes Layout müssen die Zeichenpositionen und Schriften in der Bildzeichnung angepasst werden.

### Vorschau in der Bestandsliste

Die Spalte **Etikett** zeigt eine kleine Vorschau des PNGs. Ein Klick öffnet das Etikett in voller Größe; für ein einzelnes Etikett wird auch ein Direktlink angezeigt. Fehlt ein gespeichertes Etikett, erscheint an seiner Stelle ein Strich. Auf dem [Bestands-Screenshot](images/inventory-selection.jpg) sind die kleinen Vorschaubilder zu sehen.

## SVG

### Templates

Ein SVG-Template trennt Gestaltung und Daten. Textfelder wie `name`, `category` oder `mhd` haben eine feste ID; beim Erzeugen des Etiketts wird ihr Beispieltext durch die Werte der Packung ersetzt. Das Kategoriefeld hat einen Clip-Bereich, damit langer Text nicht in die nächste Zelle läuft.

Die beiden Entwürfe haben dieselben Datenfelder. **Normal** verwendet einen hellen Hintergrund; **Dunkel** einen dunklen Verlauf mit weißer Schrift. „QR später“ ist ein Platzhalter und kein funktionsfähiger Code.

[Normal als SVG öffnen](prototypes/label-normal.svg) · [Dunkel als SVG öffnen](prototypes/label-dark.svg)

![Helles SVG-Etikett](prototypes/label-normal.svg)

![Dunkles SVG-Etikett](prototypes/label-dark.svg)

### Schriften und PNG-Erzeugung

Eine Browser-Demo kann zwischen den Templates wechseln und testweise eine eigene TTF-, OTF-, WOFF- oder WOFF2-Schrift laden. Diese Auswahl gilt nur für die Demo. Ein separater Versuch füllt die SVG-Felder mit Daten und wandelt die helle Vorlage mit `resvg_py` in ein PNG um. Dort werden gebündelte DejaVu-Schriften verwendet; hochgeladene Browser-Schriften werden nicht übernommen.

Die SVGs sind **noch nicht** Teil der FreezeKeeper-Etiketterzeugung. Bevor sie die Bitmap-Zeichnung ersetzen oder ergänzen können, müssen Template-Auswahl, dauerhafte Schriftverwaltung und die Ausgabe für den Druck geklärt werden.

## Bestandsansicht

### Suche, Spalten und Auswahl

Die Suche filtert beim Tippen nach der Beschreibung. Spaltenfilter und Sortierung wirken auf dieselbe Liste. Optionale Spalten lassen sich pro Benutzer ausblenden; Checkbox und Beschreibung bleiben sichtbar. Die Checkbox oben wählt nur die gerade sichtbaren Treffer aus oder ab. Die Fußleiste bezieht sich weiterhin auf alle ausgewählten Packungen, auch auf später ausgeblendete.

### Aktionen und Mehrfachbearbeitung

Ein Werkzeug-Symbol am Zeilenende und ein Rechtsklick öffnen dieselben Aktionen. Für mehrere ausgewählte Packungen bietet die Fußleiste gemeinsames Bearbeiten an. Nur ausgefüllte Felder werden geändert. Ungültige Auswahlen werden vollständig abgelehnt; bei einer neuen Kategorie oder einem neuen Einfrierdatum werden die MHD-Daten neu berechnet. Die [Anleitung mit Screenshots](inventory.md) zeigt den Ablauf.

## Offene Entscheidungen

Der zukünftige QR-Ablauf, die Übernahme der SVG-Templates und der Umgang mit alten Etikettlinks stehen unter [Änderungen und offene Fragen](changes.md#offene-entscheidungen-und-prufungen).
