# FreezeKeeper — Benutzerhandbuch

**Version:** 0.8  
**Sprache:** Deutsch

> Installationsanleitung: siehe [README.md](README.md)

---

## Inhaltsverzeichnis

1. [Übersicht](#1-übersicht)
2. [Das Dashboard-Widget](#2-das-dashboard-widget)
3. [Das FreezeKeeper-Panel](#3-das-freezekeeper-panel)
4. [Neuaufnahme — Gefriergut einfrieren](#4-neuaufnahme--gefriergut-einfrieren)
5. [Etikett](#5-etikett)
6. [Entnahme](#6-entnahme)
7. [Bestandsübersicht](#7-bestandsübersicht)
8. [Einstellungen](#8-einstellungen) (Kategorien, Gefriereinheiten, Zähler)
9. [Ampellogik](#9-ampellogik)

---

## 1. Übersicht

FreezeKeeper hilft dir dabei, den Überblick über deinen Gefriervorrat zu behalten. Du erfasst das Gefriergut als Einträge, druckst Etiketten mit QR-Code und buchst die Entnahme später per Scan oder direkt in Home Assistant.

**Ablauf in Kürze:**

```
Einfrieren → Etikett drucken → Einlagern
                                   ↓
                         Entnehmen → QR-Code scannen oder
                                     Entnahme in HA buchen
```

FreezeKeeper besteht aus zwei Teilen:

| Teil | Beschreibung |
|------|-------------|
| **Dashboard-Widget** | Kompakte Karte im HA-Dashboard — zeigt Ampelzähler, navigiert per Tippen zum Panel |
| **FreezeKeeper-Panel** | Vollständige UI in der HA-Seitenleiste — alle Formulare, Tabellen und Einstellungen |

---

## 2. Das Dashboard-Widget

Das Widget zeigt dir auf einen Blick, wie es um deinen Gefriervorrat steht.

<img src="mockup_dashboard_widget.svg" alt="Dashboard-Widget-Mockup" width="340">

### Die vier Kreise

| Farbe | Bedeutung | Tippen öffnet … |
|-------|-----------|-----------------|
| 🟢 Grün | Noch gut haltbar | Panel, gefiltert auf „haltbar" |
| 🟠 Orange | Im Verbrauchsfenster — jetzt verbrauchen | Panel, gefiltert auf „bald ablaufend" |
| 🔴 Rot | Haltbarkeit überschritten | Panel, gefiltert auf „abgelaufen" |
| ⬛ Dunkel | Gesamtanzahl aller aktiven Einträge | Panel, vollständige Übersicht |

### Schaltflächen oben rechts

| Symbol | Funktion |
|--------|----------|
| **＋** | Öffnet das Panel — direkt zur Neuaufnahme |
| **↑** | Öffnet das Panel — direkt zur Entnahme |
| **⚙** | Öffnet das Panel — direkt zu den Einstellungen |

---

## 3. Das FreezeKeeper-Panel

Das Panel ist die vollständige FreezeKeeper-Oberfläche. Es öffnet sich:
- automatisch, wenn du im Dashboard-Widget auf einen Kreis oder eine Schaltfläche tippst
- oder direkt über das **Schneeflocken-Icon** in der HA-Seitenleiste

Im Panel stehen alle Funktionen zur Verfügung: Bestandsübersicht, Neuaufnahme, Entnahme und Einstellungen.

Mit **←** oben links kehrst du jederzeit zum HA-Dashboard zurück.

---

## 4. Neuaufnahme — Gefriergut einfrieren

Tippe auf **＋** im Dashboard oder im Panel-Header, um einen neuen Eintrag zu erfassen.

### Formularfelder

| Feld | Pflicht | Hinweis |
|------|---------|---------|
| **Beschreibung** | Ja | Freitext, z. B. „Kichererbsen-Curry" |
| **Kategorie** | Ja | Bestimmt die Haltbarkeitsdauer (min/max Tage) |
| **Portionen** | Nein | Anzahl Portionen je Eintrag |
| **Einträge** | Nein | Anzahl gleichartiger Einträge — für jeden wird ein eigenes Etikett gespeichert |
| **Gefriereinheit** | Ja | Lagerort, z. B. „Gefriertruhe oben" |
| **Einfrierdatum** | Ja | Voreingestellt auf heute |

### MHD-Vorschau

Sobald Kategorie und Einfrierdatum ausgefüllt sind, erscheint automatisch eine grüne Zeile mit dem berechneten Mindesthaltbarkeitsdatum:

```
🟢 MHD: 01.03.2026 – 01.04.2026
```

Das ist der Zeitraum, in dem der Inhalt verbraucht werden sollte.

### Speichern und Drucken

Tippe auf **„Speichern"**, um die Einträge ohne Drucker zu erfassen. Für jeden Eintrag wird ein Etikettenbild gespeichert und in der Bestandsliste als anklickbare Vorschau gezeigt. Dort kannst du das Bild auch öffnen und später drucken.

**„x Etikett(en) speichern & an Brother senden"** erhält den bisherigen direkten Brother-Druckablauf.
„Direkt drucken“ zeigt ohne eingerichtete Druckeradresse einen Hinweis statt einen Druckfehler. **„Drucken"** öffnet den normalen Druckdialog des Browsers für das gespeicherte Etikett. **„Etikett öffnen"** zeigt das Bild und seinen Direktlink, ohne zu drucken.

---

## 5. Etikett

Jedes Etikett wird als PNG gespeichert. Mit einem eingerichteten Brother QL-820NWBc kann es zusätzlich direkt gedruckt werden (62 mm Band).

<img src="mockup_label_larger_font.svg" alt="Etikett-Mockup" width="420">

### Inhalt

| Bereich | Inhalt |
|---------|--------|
| Kopfzeile | „FreezeKeeper" + ID (z. B. `000042`) |
| Beschreibung | Freitext, groß, bei Bedarf umgebrochen |
| Info-Tabelle | Eingefroren (dd/mm/yy) · Port. · Kategorie |
| Verbrauchen bis | MHD_min – MHD_max (dd/mm/yy), rot gedruckt |
| QR-Code | Direkt-Webhook zur Entnahme-Buchung |

### Was der QR-Code enthält

Der QR-Code enthält die direkte Webhook-URL dieses Eintrags. Wenn du ihn mit der **normalen Kamera-App** deines Handys scannst, wird die Entnahme sofort gebucht — ohne dass du Home Assistant öffnen musst.

### Nachdruck

Einzelne Etiketten oder mehrere gleichzeitig kannst du jederzeit aus der Bestandsübersicht nachdrucken (siehe Abschnitt 6).

### Wenn der Druck fehlschlägt

Klappt der Druck nicht, erscheint im Panel eine rote Meldung mit dem konkreten Grund — sie bleibt stehen, bis du etwas anderes tust.

| Meldung | Bedeutung und was zu tun ist |
|---------|------------------------------|
| „Drucker nicht erreichbar (…): [Errno 113] Host is unreachable" | Der Drucker ist nicht im Netz — ausgeschaltet, im Ruhezustand oder aus dem WLAN gefallen. Prüfe, ob er eingeschaltet und angemeldet ist und ob die angezeigte Adresse noch stimmt. |
| „Drucker nicht erreichbar (…): [Errno 111] Connection refused" | Die Adresse antwortet, aber nicht auf dem Druckerport. Meist hat ein anderes Gerät die IP übernommen — feste IP-Zuweisung im Router hilft dauerhaft. |
| „Drucker-URL nicht konfiguriert" | In den Integrationseinstellungen fehlt die Adresse (Einstellungen → Geräte & Dienste → FreezeKeeper → Konfigurieren). |
| „Etikettendruck fehlgeschlagen: …" | Sonstiger Fehler. Die vollständigen Details stehen im Protokoll unter Einstellungen → System → Protokolle. |

> **Tipp:** Damit die Adresse des Druckers stabil bleibt, weise ihm im Router eine feste IP zu. Sonst kann er nach längerer Ausschaltzeit unter einer anderen Adresse auftauchen und der Druck schlägt fehl.

---

## 6. Entnahme

Es gibt zwei Wege, einen Eintrag als entnommen zu buchen:

### Weg 1 — QR-Code scannen (empfohlen)

1. Öffne die **native Kamera-App** deines Handys (iOS oder Android).
2. Halte die Kamera auf den QR-Code auf dem Etikett.
3. Tippe auf den erscheinenden Link.
4. Eine Bestätigungsseite erscheint — die Entnahme ist sofort gebucht.

> Du musst Home Assistant **nicht öffnen** und keine App starten.

### Weg 2 — Manuelle Eingabe im Panel

1. Tippe auf **↑** im Dashboard oder im Panel-Header.
2. Gib die ID vom Etikett ein, z. B. `000042`.
3. Die Eintragsdetails werden angezeigt — prüfe, ob es der richtige ist.
4. Tippe auf **„✓ Entnahme buchen"**.

### Fehlermeldungen

| Meldung | Bedeutung |
|---------|-----------|
| „ID … nicht im aktiven Bestand" | Die ID existiert nicht oder wurde bereits entnommen |

---

## 7. Bestandsübersicht

Tippe auf einen der vier Kreise im Dashboard, um das Panel mit der gefilterten Übersicht zu öffnen. Sie zeigt alle aktiven Einträge in einer Tabelle.

### Spalten

| Spalte | Inhalt |
|--------|--------|
| (Checkbox) | Auswahl für gemeinsame Aktionen |
| **Etikett** | Anklickbare Vorschau des gespeicherten Etiketts |
| **ID** | Numerische Eintrags-ID |
| **Beschreibung** | Name und Nummerierung (x/y) |
| **Kategorie** | Lebensmittelkategorie |
| **MHD** | Frühestes Verbrauchsdatum |
| **Status** | Tage bis zum frühesten oder spätesten MHD; danach negative Tageszahl. Symbol jeweils hinter der Zahl |
| **Port.** | Anzahl Portionen |
| **Einheit** | Gefriereinheit |
| **Eingefroren** | Eingegebenes Einfrierdatum |
| **Erstellt** | Datum der Erfassung |
| **Geändert** | Datum der letzten Bearbeitung; bis dahin ein Strich |
| **Aktionen** | Werkzeug-Symbol für die Aktionen dieser Zeile |

### Filtern

Das Suchfeld über der Tabelle filtert beim Tippen nach **Beschreibung**. Unter den übrigen Spaltentiteln befinden sich zusätzliche Filterfelder; auch sie aktualisieren die Tabelle sofort.

- **ID, Beschreibung:** Freitextsuche
- **Kategorie, Einheit:** Suche nach Name
- **MHD, Eingefroren, Erstellt, Geändert:** angezeigtes Datum oder Teil davon, z. B. `03.27`
- **Status:** Auswahl zwischen Alle, Haltbar, Jetzt verbrauchen und Zeitraum vorbei
- **Portionen:** Zahl

Mit **„Filter löschen"** oben rechts werden alle Filter auf einmal zurückgesetzt. Ohne aktive Filter ist der Button deaktiviert.

### Sortieren

Tippe auf einen Spaltentitel (die Schaltfläche mit ⇅), um nach dieser Spalte zu sortieren. Ein zweites Tippen kehrt die Sortierrichtung um (▲ aufsteigend / ▼ absteigend).

### Aktionen für einen Eintrag

Tippe auf das Werkzeug-Symbol am Ende einer Zeile, um die Aktionsleiste zu öffnen. Auf einem Computer kannst du stattdessen mit der rechten Maustaste auf die Zeile klicken. Ein Klick auf die Beschreibung öffnet keine Aktionen.

| Schaltfläche | Aktion |
|--------------|--------|
| **Bearbeiten** | Angaben dieses Eintrags ändern |
| **Entnehmen** | Eintrag direkt aus der Übersicht entnehmen |
| **Direkt drucken** | Etikett an den eingerichteten Brother-Drucker senden; ohne Druckeradresse erscheint ein Hinweis |
| **Drucken** | Normalen Druckdialog für das gespeicherte Etikett öffnen |
| **Etikett öffnen** | Gespeichertes Etikett und Direktlink anzeigen |
| **✕ Schließen** | Zeile wieder einklappen |

Mit **Escape** schließt du die Aktionsleiste, das Kontextmenü oder die Etikettvorschau.

### Mehrere Einträge bearbeiten

1. Suche bei Bedarf nach einer Beschreibung, zum Beispiel „Brötchen“.
2. Wähle die gewünschten Einträge aus. Die Checkbox in der Kopfzeile wählt nur die gerade angezeigten Treffer aus und kann sie auch wieder abwählen.
3. Klicke in der Fußleiste auf **Bearbeiten**. Der Dialog zeigt die Anzahl aller ausgewählten Einträge an.
4. Trage nur die Angaben ein, die für alle ausgewählten Einträge geändert werden sollen: Gefriereinheit, Beschreibung, Kategorie, Portionen oder Einfrierdatum (`TT.MM.JJJJ`). Leere Felder bleiben unverändert.
5. Klicke auf **Änderungen speichern**. Bei einer geänderten Kategorie oder einem geänderten Einfrierdatum wird das MHD neu berechnet. Die Etikettvorschau erhält danach eine neue URL.

Die Änderung wird nur gespeichert, wenn **alle** ausgewählten Einträge gültig und noch aktiv sind. Die Eintrags-ID und die Angabe „x/y“ bleiben erhalten. Mit **Escape** oder **Abbrechen** schließt du den Dialog ohne Änderung.

### Gemeinsame Aktionen

1. Setze Häkchen bei den gewünschten Einträgen (oder nutze die Checkbox in der Kopfzeile für alle sichtbaren Einträge).
2. In der Leiste am unteren Rand erscheinen die Optionen:
   - **Bearbeiten** — Angaben für alle ausgewählten Einträge ändern
   - **Entnehmen** — nach einer Bestätigung alle ausgewählten Einträge entnehmen
   - **Direkt drucken** — Etiketten an den eingerichteten Brother-Drucker senden
   - **Drucken** — den normalen Druckdialog für die ausgewählten Etiketten öffnen
   - **Etikett öffnen** — die ausgewählten Etiketten als Vorschau zeigen
   - **Aufheben** — Auswahl zurücksetzen

---

## 8. Einstellungen

Tippe auf **⚙** im Dashboard oder im Panel-Header, um die Einstellungen zu öffnen.

### Kategorien

Kategorien legen fest, wie lange ein Lebensmittel im Tiefkühler haltbar ist. Beim Einfrieren wählst du eine Kategorie aus — daraus werden MHD_min und MHD_max berechnet.

| Feld | Bedeutung |
|------|-----------|
| **Name** | Anzeigename, z. B. „Rindfleisch (roh)" |
| **Min. Tage** | Frühester empfohlener Verbrauch ab Einfrierdatum |
| **Max. Tage** | Spätester empfohlener Verbrauch ab Einfrierdatum |

**Neue Kategorie anlegen:** Tippe auf **„＋ Kategorie"**.  
**Bearbeiten:** Tippe auf **✎** neben der Kategorie.  
**Löschen:** Tippe auf **✕** neben der Kategorie (Bestätigung erforderlich).

### Gefriereinheiten

Gefriereinheiten beschreiben den Lagerort oder das Behältnis (z. B. „Gefriertruhe", „Kühlschrank Eisfach"). Sie helfen dir, die Einträge räumlich zuzuordnen.

**Neue Einheit anlegen:** Tippe auf **„＋ Gefriereinheit"**.

### Zähler

Am unteren Ende der Einstellungsseite befindet sich der Abschnitt **Zähler**. Hier kannst du festlegen, welche ID der nächste neue Eintrag erhalten soll.

| Feld | Bedeutung |
|------|-----------|
| **Nächste ID** | Startwert für den ID-Zähler — der nächste Eintrag bekommt diese Nummer |

**Anwendungsfall:** Wenn du z. B. nach einem Neustart mit ID 1000 weiterzählen möchtest, trage dort `1000` ein und tippe auf **„✓ Setzen"**.

> Die Einstellung gilt sofort — bereits bestehende Einträge werden nicht verändert.

> **Hinweis:** Druckermodell, Etikettenbreite und weitere technische Einstellungen werden einmalig bei der Installation in Home Assistant konfiguriert (Einstellungen → Geräte & Dienste → FreezeKeeper → Konfigurieren).

---

## 9. Ampellogik

Der Status jedes Eintrags wird täglich neu berechnet:

| Symbol | Status | Bedingung |
|--------|--------|-----------|
| 🟢 | Noch haltbar | Heute liegt vor dem frühesten Verbrauchsdatum (MHD_min) |
| 🟠 | Jetzt verbrauchen | Heute liegt zwischen MHD_min und MHD_max |
| 🔴 | Abgelaufen | Heute liegt nach dem spätesten Verbrauchsdatum (MHD_max) |

**Beispiel:** Eingefroren am 01.01.2026, Kategorie „Fertiggericht mit Geflügel" (60–90 Tage)

| Zeitraum | Status |
|----------|--------|
| bis 28.02.2026 | 🟢 Noch haltbar |
| 01.03. – 01.04.2026 | 🟠 Jetzt verbrauchen |
| ab 02.04.2026 | 🔴 Abgelaufen |

> Abgelaufene Einträge bleiben im Bestand sichtbar, bis du sie aktiv entnimmst — so geht nichts verloren und du siehst genau, was aufgebraucht werden muss.
