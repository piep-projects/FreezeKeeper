# Bestand und Mehrfachbearbeitung

Öffne das **FreezeKeeper**-Panel in Home Assistant und wähle **Gesamtbestand**, um die aktiven Packungen zu sehen.

## Packungen finden und auswählen

Das Suchfeld filtert beim Tippen nach der Beschreibung. Die Ansicht wird dabei nicht vollständig neu aufgebaut und springt nicht an den Anfang. Die Felder unter den Spaltentiteln bieten weitere Filter; ein Klick auf einen Spaltentitel ändert die Sortierung. Über **Spalten** kannst du optionale Spalten ausblenden. Checkbox und Beschreibung bleiben sichtbar. Die Spaltenauswahl wird in diesem Browser für den jeweiligen Home-Assistant-Benutzer gespeichert. Ein Klick außerhalb des Menüs oder Escape schließt es.

Wähle einzelne Packungen über ihre Checkboxen aus. Die Checkbox in der Kopfzeile wählt nur die gerade sichtbaren, gefilterten Einträge aus oder hebt deren Auswahl wieder auf. Sie zeigt ein leeres Kästchen, einen Haken oder einen Strich, je nachdem, ob keiner, alle oder einige der sichtbaren Einträge ausgewählt sind. Bereits ausgewählte Einträge bleiben auch nach einer Änderung des Filters ausgewählt; die Anzahl und Aktionen in der Fußleiste berücksichtigen sie weiterhin.

![Gefilterter Bestand mit zwei von drei ausgewählten Beispiel-Packungen](images/inventory-selection.jpg)

## Mehrere Packungen in ein anderes Fach verschieben

1. Suche nach der Beschreibung, zum Beispiel **Brötchen**.
2. Wähle die Packungen aus, die du verschieben möchtest. Wenn alle sichtbaren Treffer betroffen sind, nutze die Checkbox in der Kopfzeile.
3. Wähle in der Fußleiste **Bearbeiten**.
4. Wähle unter **Gefriereinheit** das neue Fach und lasse die übrigen Felder leer.
5. Wähle **Änderungen speichern**.

Der Dialog zeigt die Gesamtzahl der ausgewählten Packungen. Du kannst dort auch **Beschreibung**, **Kategorie**, **Portionen** und **Einfrierdatum** für alle ausgewählten Einträge ändern. Leere Felder bleiben unverändert. Bei einer Änderung der Kategorie oder des Einfrierdatums werden beide MHD-Daten neu berechnet. Die Packungs-IDs und die Nummerierung `x/y` bleiben erhalten.

![Mehrfachbearbeitung mit ausgewählter Gefriereinheit](images/bulk-edit.jpg)

FreezeKeeper prüft die gesamte Auswahl vor dem Speichern. Wenn eine Packung fehlt oder bereits entnommen wurde, wird keine der ausgewählten Packungen geändert. Bei einem Fehler bleiben die Eingaben und die Auswahl im Dialog erhalten. **Abbrechen** oder Escape schließt ihn ohne Änderung.

## Weitere Aktionen

Das kleine Werkzeug-Symbol am Ende einer Zeile öffnet die Aktionen für diesen Eintrag. Am Computer kannst du dieselben Aktionen über einen Rechtsklick auf die Zeile öffnen. Ein Klick auf die Beschreibung öffnet kein Menü. Escape schließt eine geöffnete Etikettvorschau, ein Kontextmenü, die Zeilenaktionen oder das Spaltenmenü, jeweils eine Ebene nach der anderen.

Sobald mindestens eine Packung ausgewählt ist, bietet die Fußleiste **Bearbeiten**, **Entnehmen**, **Direkt drucken**, **Drucken**, **Etikett öffnen** und **Aufheben** an. Vor der Entnahme wird eine Bestätigung verlangt. Die drei Etikettaktionen sind unter [Etiketten und Drucken](labels.md) beschrieben.
