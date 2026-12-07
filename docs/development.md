# Entwicklung

Diese Seite beschreibt die Ergänzungen im FreezeKeeper-Fork und ihren technischen Stand. Die Bedienung steht unter [Bestand](inventory.md) und [Etiketten und Drucken](labels.md). Die Änderungen laufen bisher in einer lokalen Home-Assistant-Testinstanz; auf dem produktiven Home Assistant Green sind sie nicht installiert.

## Gespeicherte Etiketten und Vorschau

Beim Anlegen und Abrufen aktiver Einträge erzeugt `label_printer.py` mit Pillow für jede Packung ein PNG. `ensure_label_images()` speichert es unter `config/www/freezekeeper-labels/`. Der Dienst in `__init__.py` ergänzt die Antwort um `label_url`, zum Beispiel `/local/freezekeeper-labels/<dateiname>.png`. Damit kann das Etikett später auch ohne eingerichteten Drucker geöffnet und gedruckt werden.

Der Dateiname enthält die Packungs-ID, einen aus dem Etikettinhalt abgeleiteten Hash und eine Layout-Version. Ändert sich ein Eintrag, erhält sein Etikett eine neue URL; alte PNGs bleiben für bereits verwendete Direktlinks erhalten. Der Ordner `www` wird von Home Assistant ohne Anmeldung ausgeliefert. Im aktuellen QR-Code steht weiterhin ein Webhook-Link, der beim Aufruf sofort die Entnahme bucht. Diese Etiketten und Direktlinks sind daher nur für das vorgesehene lokale Netz gedacht.

Im Panel zeigt die Spalte **Etikett** ein kleines, anklickbares Vorschaubild; fehlt eine `label_url`, steht dort ein Strich. Ein Klick öffnet den Dialog mit dem PNG und bei einem einzelnen Eintrag mit einem Direktlink. Die Schaltfläche **Drucken** verwendet das gespeicherte Bild und öffnet den Browser-Druckdialog. **Direkt drucken** verwendet weiterhin den Brother-Druckpfad aus `label_printer.py`. Das Bild in der Bestandsliste ist auf dem [Screenshot des Bestands](images/inventory-selection.jpg) zu sehen.

| Teil | Zuständige Datei |
| --- | --- |
| PNG erzeugen, speichern und an Brother senden | `custom_components/freezekeeper/label_printer.py` |
| `label_url` an Einträge anhängen und Dienste registrieren | `custom_components/freezekeeper/__init__.py` |
| Vorschaubild, Dialog und Browser-Druck | `custom_components/freezekeeper/freezekeeper-panel.html` |

Die Panel-Datei liegt zusätzlich unter `www/freezekeeper-panel.html`. Beide Kopien müssen bei Änderungen identisch bleiben; `__init__.py` kopiert die ausgelieferte Fassung beim Start nach `config/www/` der Home-Assistant-Instanz.

## Bestand und Mehrfachbearbeitung

Das Panel filtert die Liste beim Tippen nach der **Beschreibung**, ohne die ganze Ansicht neu aufzubauen. Weitere Filter stehen unter den Spaltenüberschriften. Optionale Spalten werden im Browser pro Home-Assistant-Benutzer gespeichert; Checkbox und Beschreibung bleiben sichtbar. Die Kopf-Checkbox wählt nur sichtbare Treffer aus oder ab, während die Fußleiste auf alle ausgewählten IDs wirkt, auch wenn ein späterer Filter einzelne Zeilen ausblendet.

Ein kleines Werkzeug-Symbol am Zeilenende und ein Rechtsklick öffnen dieselben Aktionen. Für mehrere ausgewählte Packungen bietet die Fußleiste **Bearbeiten** an. Das Panel sendet nur ausgefüllte Felder an den Dienst `freezekeeper.update_entries`. `store.py` prüft alle IDs und Werte vor der Änderung und speichert die Einträge gemeinsam. Eine ungültige Auswahl wird vollständig abgelehnt. Bei neuer Kategorie oder neuem Einfrierdatum werden beide MHD-Daten neu berechnet; ID und Packungsnummerierung bleiben bestehen. Danach werden die betroffenen Etikett-URLs neu ermittelt.

Die zugehörigen Prüfungen stehen in `tests/test_bulk_edit.py`: gezielte Änderungen, Ablehnung einer ungültigen Auswahl, MHD-Neuberechnung und neue Etikett-URL nach einer Änderung. Die [Bedienung mit Screenshots](inventory.md) steht im Handbuch.

## SVG-Vorlagen als Experiment

Die [helle Vorlage](prototypes/label-normal.svg) und die [dunkle Vorlage](prototypes/label-dark.svg) sind Kopien aus einem **separaten Prototyp**, damit die Gestaltung hier sichtbar und diskutierbar ist. Beide haben dieselben Datenfelder als SVG-Element-IDs: `entry-id`, `name`, `frozen-date`, `portions`, `category` und `mhd`. Der Text wird am jeweiligen Element ersetzt; das Feld `category` ist durch `category-clip` begrenzt. Die dunkle Variante verwendet einen vertikalen Verlauf und weiße Schrift. Das Feld „QR später“ ist nur ein Platzhalter.

![Helle Etikettvorlage](prototypes/label-normal.svg)

![Dunkle Etikettvorlage](prototypes/label-dark.svg)

Im separaten Prototyp füllt `render.py` die SVG-Felder aus JSON-Daten und erzeugt mit `resvg_py` ein PNG. Eine Browser-Testseite wechselt zwischen beiden Vorlagen und lädt testweise TTF-, OTF-, WOFF- oder WOFF2-Schriften. Die gewählte Schrift bleibt nur in diesem Browser-Tab. Der Python-Renderer verwendet derzeit gebündelte DejaVu-Schriften und verarbeitet nur die helle Vorlage; die Auswahl aus der Browser-Testseite wird nicht übernommen.

**Stand:** FreezeKeeper selbst verwendet weiterhin Pillow. Es gibt noch keine Vorlagen- oder Schriftauswahl in der Integration. Die SVGs sind weder Druckvorlagen des aktuellen Brother-Ablaufs noch Grundlage der gespeicherten PNGs. Vor einer Übernahme müssen Rendering, Schriftverwaltung, Druckbarkeit und der Betrieb auf Home Assistant Green geprüft werden.

## Offene Arbeit

Die noch zu treffenden Entscheidungen stehen gesammelt unter [Änderungen und offene Fragen](changes.md#offene-entscheidungen-und-prufungen). Besonders wichtig sind das spätere QR-Ziel mit bestätigter Entnahme, der Umgang mit alten Etikettlinks und Tests mit echtem Drucker. Ausführliche Testnotizen liegen in der lokalen Projektübergabe; die hier veröffentlichten SVGs und Screenshots enthalten keine funktionsfähigen QR-Codes oder Zugangsdaten.
