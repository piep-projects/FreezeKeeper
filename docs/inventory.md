# Bestand und Mehrfachbearbeitung

Öffne das **FreezeKeeper**-Panel in Home Assistant und wähle **Gesamtbestand**. Hier siehst du alle aktiven Einträge.

## Komponenten

### Gesamtbestand

In der Kopfzeile kannst du einen neuen Eintrag anlegen (**+**), zur Entnahme wechseln (**↑**) oder die Einstellungen (**⚙**) öffnen. **Filter löschen** entfernt den Suchbegriff und alle Filter; ohne aktive Filter ist der Button deaktiviert. Eine bestehende Auswahl bleibt dabei erhalten.

### Liste

Jede Zeile steht für einen Eintrag. Unter der Beschreibung zeigt `1/3` beispielsweise den ersten von drei gemeinsam erfassten Einträgen. Das kleine Etikettbild öffnet die Vorschau. Der Status zeigt die Tage bis zum frühesten oder spätesten MHD; danach wird die Tageszahl negativ. Haken oder Fragezeichen stehen hinter der Zahl. Welches MHD gemeint ist, steht im Tooltip. Die Farbe ergänzt die Zahl.

Ein Klick auf einen Spaltentitel sortiert die Liste; ein zweiter Klick kehrt die Reihenfolge um. Die Felder direkt unter den Titeln filtern die angezeigten Werte der jeweiligen Spalte. Beim MHD ist das das früheste Verbrauchsdatum. Über **Spalten** blendest du nicht benötigte Spalten aus. Checkbox und Beschreibung bleiben immer sichtbar. Die Spaltenauswahl wird in diesem Browser für deinen Home-Assistant-Benutzer gespeichert. Ein Klick außerhalb des Menüs oder Escape schließt es.

Unter **Status** wählst du **Alle**, **Haltbar**, **Jetzt verbrauchen** oder **Zeitraum vorbei**.

**Eingefroren** ist das eingegebene Einfrierdatum. **Erstellt** zeigt, wann der Eintrag erfasst wurde; **Geändert** zeigt die letzte Bearbeitung und bis dahin einen Strich. Alle drei Daten sind über **Spalten** ein- und ausblendbar.

### Suchfeld

Das Suchfeld **Beschreibung suchen…** filtert beim Tippen nach der Beschreibung. Groß- und Kleinschreibung spielen keine Rolle. Die Liste wird sofort aktualisiert, ohne an den Anfang zu springen. Suchfeld und Spaltenfilter wirken zusammen.

### Auswahl und Fußleiste

Die Checkbox einer Zeile wählt einen Eintrag aus. Die Checkbox in der Kopfzeile wählt alle gerade sichtbaren Treffer aus oder hebt deren Auswahl wieder auf. Sie ist leer, zeigt einen Haken oder einen Strich, je nachdem, ob keiner, alle oder einige der sichtbaren Einträge ausgewählt sind.

Ausgewählte Einträge bleiben ausgewählt, wenn du den Suchbegriff oder einen Filter änderst. Die Fußleiste zeigt die Gesamtzahl und die Aktionen für **alle** ausgewählten Einträge, auch für gerade ausgeblendete. Mit **✕ Aufheben** löschst du die gesamte Auswahl.

## Einträge finden und auswählen

Gib zum Beispiel **Brötchen** in das Suchfeld ein. Die Liste zeigt sofort nur Einträge mit „Brötchen“ in der Beschreibung. Wähle die gewünschten Zeilen per Checkbox aus. Im Beispiel sind zwei von sechs Einträgen markiert; deshalb zeigt die Checkbox oben einen Strich.

![Gefilterter Bestand mit zwei von sechs ausgewählten Beispiel-Einträgen](images/inventory-selection.jpg)

## Einträge ändern

Wähle die Einträge aus und klicke in der Fußleiste auf **Bearbeiten**. Der Dialog zeigt, wie viele Einträge geändert werden. Trage nur die Werte ein, die für alle ausgewählten Einträge gelten sollen: **Gefriereinheit**, **Beschreibung**, **Kategorie**, **Portionen** oder **Einfrierdatum** im Format `TT.MM.JJJJ`. Leere Felder und die Auswahl **Unverändert** lassen den bisherigen Wert stehen.

Bei einer Änderung der Kategorie oder des Einfrierdatums werden beide MHD-Daten neu berechnet. Die Eintrags-IDs und die Nummerierung `x/y` bleiben erhalten.

### Beispiel: Einträge in ein anderes Fach verschieben

1. Suche nach der Beschreibung, zum Beispiel **Brötchen**.
2. Wähle die Einträge aus, die du verschieben möchtest. Wenn alle sichtbaren Treffer betroffen sind, nutze die Checkbox in der Kopfzeile.
3. Wähle in der Fußleiste **Bearbeiten**.
4. Wähle unter **Gefriereinheit** das neue Fach und lasse die übrigen Felder leer.
5. Wähle **Änderungen speichern**.

![Mehrfachbearbeitung mit ausgewählter Gefriereinheit](images/bulk-edit.jpg)

FreezeKeeper prüft die gesamte Auswahl vor dem Speichern. Wenn ein Eintrag fehlt oder bereits entnommen wurde, wird keiner der ausgewählten Einträge geändert. Bei einem Fehler bleiben Eingaben und Auswahl im Dialog erhalten. **Abbrechen** oder Escape schließt ihn ohne Änderung.

## Weitere Aktionen

Das kleine Werkzeug-Symbol am Ende einer Zeile öffnet die Aktionen für diesen Eintrag, darunter **Bearbeiten**. Am Computer erreichst du sie auch per Rechtsklick auf die Zeile. Ein Klick auf die Beschreibung öffnet kein Menü. Escape schließt ein geöffnetes Menü oder die Etikettvorschau.

Sobald mindestens ein Eintrag ausgewählt ist, bietet die Fußleiste **Bearbeiten**, **Entnehmen**, **Direkt drucken**, **Drucken**, **Etikett öffnen** und **Aufheben** an. Bei **Entnehmen** bestätigst du die gesamte Auswahl, bevor sie aus dem Bestand entfernt wird. Die drei Etikettaktionen sind unter [Etiketten und Drucken](labels.md) beschrieben.
