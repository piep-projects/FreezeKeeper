# Bestand und Mehrfachbearbeitung

Öffne das **FreezeKeeper**-Panel in Home Assistant und wähle **Gesamtbestand**. Hier siehst du alle Packungen, die derzeit eingelagert sind.

## Komponenten

### Gesamtbestand

In der Kopfzeile kannst du ein neues Produkt einlagern (**+**), zur Entnahme wechseln (**↑**) oder die Einstellungen (**⚙**) öffnen. **✕ Filter** entfernt den Suchbegriff und alle Spaltenfilter. Eine bestehende Auswahl bleibt dabei erhalten.

### Liste

Jede Zeile steht für eine Packung. Unter der Beschreibung zeigt `1/3` beispielsweise die erste von drei gemeinsam erfassten Packungen. Das kleine Etikettbild öffnet die Vorschau; der farbige Punkt zeigt den Haltbarkeitsstatus.

Ein Klick auf einen Spaltentitel sortiert die Liste; ein zweiter Klick kehrt die Reihenfolge um. Die Felder direkt unter den Titeln filtern die jeweilige Spalte. Über **Spalten** blendest du nicht benötigte Spalten aus. Checkbox und Beschreibung bleiben immer sichtbar. Die Spaltenauswahl wird in diesem Browser für deinen Home-Assistant-Benutzer gespeichert. Ein Klick außerhalb des Menüs oder Escape schließt es.

### Suchfeld

Das Suchfeld **Beschreibung suchen…** filtert beim Tippen nach der Beschreibung. Groß- und Kleinschreibung spielen keine Rolle. Die Liste wird sofort aktualisiert, ohne an den Anfang zu springen. Suchfeld und Spaltenfilter wirken zusammen.

### Auswahl und Fußleiste

Die Checkbox einer Zeile wählt eine Packung aus. Die Checkbox in der Kopfzeile wählt alle gerade sichtbaren Treffer aus oder hebt deren Auswahl wieder auf. Sie ist leer, zeigt einen Haken oder einen Strich, je nachdem, ob keiner, alle oder einige der sichtbaren Einträge ausgewählt sind.

Ausgewählte Packungen bleiben ausgewählt, wenn du den Suchbegriff oder einen Filter änderst. Die Fußleiste zeigt die Gesamtzahl und die Aktionen für **alle** ausgewählten Packungen, auch für gerade ausgeblendete. Mit **✕ Aufheben** löschst du die gesamte Auswahl.

## Produkte finden und auswählen

Gib zum Beispiel **Brötchen** in das Suchfeld ein. Die Liste zeigt sofort nur Packungen mit „Brötchen“ in der Beschreibung. Wähle die gewünschten Zeilen per Checkbox aus. Im Beispiel sind zwei von drei Packungen markiert; deshalb zeigt die Checkbox oben einen Strich.

![Gefilterter Bestand mit zwei von drei ausgewählten Beispiel-Packungen](images/inventory-selection.jpg)

## Produkte ändern

Wähle die Packungen aus und klicke in der Fußleiste auf **Bearbeiten**. Der Dialog zeigt, wie viele Einträge geändert werden. Trage nur die Werte ein, die für alle ausgewählten Packungen gelten sollen: **Gefriereinheit**, **Beschreibung**, **Kategorie**, **Portionen** oder **Einfrierdatum**. Leere Felder und die Auswahl **Unverändert** lassen den bisherigen Wert stehen.

Bei einer Änderung der Kategorie oder des Einfrierdatums werden beide MHD-Daten neu berechnet. Die Packungs-IDs und die Nummerierung `x/y` bleiben erhalten.

### Beispiel: Produkte in ein anderes Fach verschieben

1. Suche nach der Beschreibung, zum Beispiel **Brötchen**.
2. Wähle die Packungen aus, die du verschieben möchtest. Wenn alle sichtbaren Treffer betroffen sind, nutze die Checkbox in der Kopfzeile.
3. Wähle in der Fußleiste **Bearbeiten**.
4. Wähle unter **Gefriereinheit** das neue Fach und lasse die übrigen Felder leer.
5. Wähle **Änderungen speichern**.

![Mehrfachbearbeitung mit ausgewählter Gefriereinheit](images/bulk-edit.jpg)

FreezeKeeper prüft die gesamte Auswahl vor dem Speichern. Wenn eine Packung fehlt oder bereits entnommen wurde, wird keine der ausgewählten Packungen geändert. Bei einem Fehler bleiben Eingaben und Auswahl im Dialog erhalten. **Abbrechen** oder Escape schließt ihn ohne Änderung.

## Weitere Aktionen

Das kleine Werkzeug-Symbol am Ende einer Zeile öffnet die Aktionen für diese Packung. Am Computer erreichst du sie auch per Rechtsklick auf die Zeile. Ein Klick auf die Beschreibung öffnet kein Menü. Escape schließt ein geöffnetes Menü oder die Etikettvorschau.

Sobald mindestens eine Packung ausgewählt ist, bietet die Fußleiste **Bearbeiten**, **Entnehmen**, **Direkt drucken**, **Drucken**, **Etikett öffnen** und **Aufheben** an. Bei **Entnehmen** bestätigst du die gesamte Auswahl, bevor sie aus dem Bestand entfernt wird. Die drei Etikettaktionen sind unter [Etiketten und Drucken](labels.md) beschrieben.
