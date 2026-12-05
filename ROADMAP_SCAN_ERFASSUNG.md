# FreezeKeeper — Roadmap-Vorschlag: Erfassen per Code (ohne Etikettendrucker)

> **Status: Entwurf zur Diskussion (04.12.2026, ergänzt 05.12.2026).** Beschlossen ist
> bisher nur 4.0 (zwei getrennte Einstiege zur Neuaufnahme). Alles andere ist Vorschlag.
> Das Dokument trennt **Ist-Stand** (im Code v0.3.8 nachgesehen), **Vorschlag** und
> **offene Punkte**. Was nicht ausprobiert wurde, ist als *ungetestet* markiert.

---

## 1. Ziel

Neue Ware soll mit möglichst wenig Aufwand in die Tiefkühltruhe gebucht werden: Code scannen, Namen eingeben, fertig. Weitere Angaben lassen sich später ergänzen. Der bestehende Ablauf mit Brother-Etiketten bleibt unverändert erhalten.

Drei Arten von Codes sollen nebeneinander funktionieren:

| Code | bezeichnet | Beispiel |
|---|---|---|
| FreezeKeeper-Etikett (Brother-Druck) | **eine Packung** | wie heute |
| Vorgedruckter QR-Aufkleber | **eine Packung** | Bogen mit QR-Aufklebern liegt auf der Truhe |
| Produkt-Barcode (EAN) | **eine Sorte** — beliebig viele Packungen | TK-Pizza Margherita, 3 Stück |

---

## 2. Ist-Stand (im Code nachgesehen)

- Jede Packung ist ein eigener Datensatz mit fortlaufender ID (`store.py`, FDS FA-01.3). Bei „Packungen: 10“ entstehen 10 Datensätze.
- Das QR-Etikett enthält die Webhook-URL `…/api/webhook/<webhook_id>?id=<ID>`. **Ein einfacher GET-Aufruf bucht die Entnahme sofort** (`webhook.py`). Eine Anmeldung ist nicht nötig, der Webhook verlässt sich auf das Heimnetz.
- Im Panel gibt es bereits eine **Entnahme mit Bestätigung**: ID eingeben, Details prüfen, „✓ Entnahme buchen“ (`freezekeeper-panel.html`, `_vWithdraw`).
- Das Panel `/freezekeeper` ist ein iframe-Panel (`/local/freezekeeper-panel.html`) und erfordert die HA-Anmeldung. Es liest heute **keine URL-Parameter** aus.
- Es gibt **keine Funktion zum Bearbeiten** einer Packung. Die Services sind `add_entries`, `withdraw`, `get_entries`, `print_labels` sowie die Konfigurations-Services.
- `mhd_min`/`mhd_max` und `category_id` sind Pflichtfelder. Die Haltbarkeit wird immer aus der Kategorie berechnet.
- Das Druckermodell ist fest eingetragen (`QL-820NWB`).

---

## 3. Grundsätze des Vorschlags

1. **Der Scan liefert nur einen Code.** Anlegen, Ändern und Entnehmen laufen im angemeldeten Panel über die bestehenden HA-Services. Es entsteht **kein neuer ungeschützter Schreibzugriff**.
2. **Bestehendes bleibt Standard.** Brother-Druck, vorhandene Etiketten und die heutige Sofort-Entnahme funktionieren ohne Umstellung weiter.
3. **Die Packung bleibt die Grundeinheit.** Ampel, Zähler und Bestandsliste zählen weiterhin Packungen. Eine Sorte ist nur eine Gruppierung darüber.
4. **Wie gescannt wird, ist austauschbar.** Native Kamera-App, PWA, Handscanner oder MQTT-Brücke: FreezeKeeper bietet eine Andockstelle an und baut selbst keinen Scanner ein.
5. **Keine Pflicht zu externen Diensten.** Ein Produkt-Lookup (z. B. Open Food Facts) ist höchstens eine spätere, ausdrücklich einzuschaltende Option.

---

## 4. Ablauf

### 4.0 Zwei Einstiege zur Neuaufnahme — *entschieden 05.12.2026*

Neuaufnahmen kommen über zwei getrennte Einstiege mit eigenen Formularen:

| | Neuaufnahme mit Etikettendruck | Neu erfassen mit vorhandenem Code |
|---|---|---|
| Einstieg | ＋ im Panel (wie heute) | nur über einen Scan (Deep-Link `?code=`, 4.1) eines unbekannten Codes |
| Formular | heutiges `_vAdd`, **unverändert** | neue Ansicht 5.1 |
| Code | FreezeKeeper vergibt die ID und druckt sie | liegt schon vor (Aufkleber oder EAN) |
| Pflichtfelder | Name, Kategorie, Gefriereinheit (wie heute; die Kategorie liefert die Haltbarkeit, die auf dem Etikett steht, `label_printer.py`) | nur Name (4.3) |
| Abschluss | „🖨 n Etikett(en) drucken & speichern“ | „✓ Einlagern“, ohne Druck |

Gründe: Der bestehende Druckablauf bleibt unberührt (Grundsatz 2), und jedes Formular verlangt nur die Felder, die sein Weg braucht.

Folge dieser Entscheidung: Ohne Drucker gibt es im Panel **keinen ＋-Einstieg**. Wer keinen Scanner zur Hand hat oder einen Code von Hand eingeben will, kommt nicht in „Neu erfassen“. Dasselbe betrifft den Rückfall bei fehlendem HTTPS (Kamera im Browser nicht verfügbar). Ob dafür eine Code-Eingabe nötig ist, ist offen (Punkt 7).

### 4.1 Andockstelle: Deep-Link ins Panel

```
https://<ha>/freezekeeper?code=<CODE>
```

Jeder Scanner öffnet diese Adresse oder ruft sie auf. Das Panel löst den Code auf und zeigt die passende Ansicht (4.2). Vorgedruckte QR-Aufkleber können diese URL direkt enthalten. Dann reicht die native Kamera-App, und die HA-Anmeldung kommt automatisch ins Spiel.

> *Ungetestet:* ob HA den Query-String bis ins iframe-Panel durchreicht. Falls nicht,
> kann das Panel ihn über `parent.location` lesen, weil der Ursprung derselbe ist. Das
> Panel greift bereits heute auf `parent.location` zu. Ebenfalls ungetestet: ob die
> Kamera-App auf iOS/Android den Link in der HA-Companion-App oder im Browser öffnet.

Zusätzlich wird ein lesender Service `freezekeeper.resolve_code` vorgeschlagen. Er liefert Typ und Treffer für externe Werkzeuge (PWA, Automationen), ohne etwas zu schreiben.

### 4.2 Was nach dem Scan passiert

```
                     Code gescannt
                          │
          ┌───────────────┼──────────────────────────┐
          ▼               ▼                          ▼
     unbekannt     gehört zu PACKUNG           gehört zu SORTE (EAN)
          │               │                          │
          ▼          aktiv? ──nein──▶ „bereits      aktive Packungen?
   „Neu erfassen“     │ ja            entnommen“     │ ja          │ nein
   Name + Anzahl      ▼               (Aufkleber:    ▼             ▼
   (Rest Standard)  Details           neu vergeben?) Liste,      „Wieder
          │         [Entnahme                       [Älteste     einlagern“
          ▼          bestätigen]                     entnehmen]  (vorbelegt)
   Aufkleber → 1 Packung     [Bearbeiten]            [+1 hinzufügen]
   EAN → n Packungen der Sorte
```

- **Aufkleber-Code**: gehört immer zu genau **einer** Packung. Fünf Packungen brauchen fünf Aufkleber.
- **EAN-Code**: wird beim ersten Erfassen als Sorte gemerkt. Beim nächsten Scan steht der Name schon da. Hinzufügen legt eine weitere Packung mit eigener interner ID an.
- **Entnahme bei einer Sorte**: Vorschlag ist „älteste zuerst“ (nach Einfrierdatum). Wer eine andere Packung meint, wählt sie in der Liste aus.

### 4.3 Minimal erfassen, später ergänzen

| Feld | beim Scan | Standard |
|---|---|---|
| Name | **Pflicht** | bei bekannter Sorte vorbelegt |
| Anzahl Packungen | nur bei EAN | 1 |
| Einfrierdatum | – | heute |
| Gefriereinheit | – | zuletzt benutzte |
| Kategorie | optional | „ohne Kategorie“ (siehe offene Punkte) |
| Haltbarkeit | optional | aus Kategorie, **pro Packung überschreibbar** |
| Portionen | – | 1 |

Die Bestandsliste bekommt einen Filter **„unvollständig“** für Einträge ohne Kategorie oder Haltbarkeit.

### 4.4 Bestätigte Entnahme über Etiketten

Für die Brother-Etiketten kommt eine neue Einstellung hinzu:

- **Sofort buchen** (Standard, wie heute)
- **Mit Bestätigung**: Der QR-Code führt auf eine Seite mit den Packungsdetails und dem Knopf „Entnahme buchen“. Gebucht wird erst dann, nicht schon beim Öffnen des Links.

Die Bestätigung könnte im Panel stattfinden (Deep-Link, mit Anmeldung) oder auf der Webhook-Seite (GET zeigt die Details, POST bucht). Welcher Weg, ist ein offener Punkt.

---

## 5. UI-Skizzen (Panel, mobil)

### 5.1 Unbekannter Code

Diese Ansicht öffnet sich nur nach dem Scan eines unbekannten Codes (4.0). Die heutige Neuaufnahme mit Druck bleibt daneben unverändert bestehen.

```
╔══════════════════════════════════╗
║  ←  Neu erfassen                 ║
╠══════════════════════════════════╣
║  Code: 4001234567890  (Barcode)  ║
║                                  ║
║  Name                            ║
║  ┌──────────────────────────┐    ║
║  │ Pizza Margherita         │    ║
║  └──────────────────────────┘    ║
║                                  ║
║  Packungen    Gefriereinheit     ║
║  ┌───────┐    ┌──────────────┐   ║
║  │  − 2 +│    │ Truhe      ▼ │   ║
║  └───────┘    └──────────────┘   ║
║                                  ║
║  ▸ Weitere Angaben (optional)    ║
║                                  ║
╠══════════════════════════════════╣
║  [        ✓ Einlagern         ]  ║
╚══════════════════════════════════╝
```

### 5.2 Bekannte Sorte (EAN)

```
╔══════════════════════════════════╗
║  ←  Pizza Margherita             ║
╠══════════════════════════════════╣
║  3 Packungen in der Truhe        ║
║                                  ║
║  🟢 #000412  eingefr. 02.10.2026 ║
║  🟢 #000437  eingefr. 15.11.2026 ║
║  🟢 #000438  eingefr. 15.11.2026 ║
║                                  ║
╠══════════════════════════════════╣
║  [ ↑ Älteste entnehmen  ]        ║
║  [ ＋ Eine hinzufügen   ]        ║
╚══════════════════════════════════╝
```

„Älteste entnehmen“ öffnet die bestehende Bestätigungsansicht. Ein Tipp auf eine Zeile wählt gezielt diese Packung.

### 5.3 Packung (Aufkleber oder Etikett)

```
╔══════════════════════════════════╗
║  ←  Gulasch                      ║
╠══════════════════════════════════╣
║  Kategorie    ⚠ ohne Kategorie   ║
║  Eingefroren  28.11.2026         ║
║  Haltbar bis  –                  ║
║  Einheit      Truhe              ║
╠══════════════════════════════════╣
║  [ ✓ Entnahme buchen ]           ║
║  [ ✎ Bearbeiten      ]           ║
╚══════════════════════════════════╝
```

### 5.4 Bearbeiten (neu)

```
╔══════════════════════════════════╗
║  ←  Bearbeiten  #000451          ║
╠══════════════════════════════════╣
║  Name        [ Gulasch         ] ║
║  Kategorie   [ Fertiggericht ▼ ] ║
║  Haltbarkeit ◉ aus Kategorie     ║
║              ○ eigene:           ║
║                [01.02.] – [01.04.]║
║  Portionen   [ 4 ]               ║
║  Einheit     [ Truhe         ▼ ] ║
╠══════════════════════════════════╣
║  [ Speichern ]   [ 🖨 Etikett ]  ║
╚══════════════════════════════════╝
```

---

## 6. Datenmodell (Vorschlag)

| Änderung | Zweck |
|---|---|
| `FreezeEntry.code: str \| None` | Aufkleber-Code oder EAN der Packung |
| `FreezeEntry.code_kind: "pack" \| "product" \| None` | Unterscheidung Einzel-Packung oder Sorte |
| `category_id` optional | Erfassen ohne Kategorie |
| `mhd_min`/`mhd_max` optional + `mhd_manual: bool` | eigene Haltbarkeit pro Packung |
| Speicherversion erhöhen + Migration | Bestandsdaten laufen ohne Eingriff weiter |

**Sorte ohne eigene Tabelle (Vorschlag):** Eine Sorte ist einfach die Menge aller Packungen mit derselben EAN. Name und Standardwerte kommen aus der zuletzt erfassten Packung, auch wenn diese schon entnommen ist. Das spart eine neue Verwaltungsebene. Eine eigene Sortentabelle ist erst nötig, wenn Sorten unabhängig vom Bestand gepflegt werden sollen (offener Punkt).

Neue Services: `update_entry` (angemeldet) und `resolve_code` (nur lesend).

---

## 7. Roadmap — einzeln prüfbare Pull Requests

| Phase | Inhalt | Nutzen auch ohne Scan |
|---|---|---|
| **1** | Packung bearbeiten (`update_entry`, Ansicht 5.4), Haltbarkeit pro Packung überschreibbar | ja |
| **2** | Bestätigte Entnahme als Option für Etiketten (4.4), Standard bleibt „sofort“ | ja |
| **3** | Deep-Link `?code=`, `resolve_code`, Feld `code`, Minimal-Erfassung, Filter „unvollständig“, vorgedruckte QR-Aufkleber | – |
| **4** | Sorten über EAN: Gruppierung, Anzahl, „Älteste entnehmen“, „+1“ | – |
| **5** *(extern)* | Scanner-Werkzeuge (PWA, MQTT-Brücke …) in einem eigenen Repository, angebunden über Phase 3 | – |
| später / offen | Bogen-Generator für QR-Aufkleber (A4-PDF), Produkt-Lookup, wählbares Druckermodell | – |

Jede Phase aktualisiert FDS, Handbuch und README im selben Pull Request und wird gegen eine echte HA-Instanz getestet.

---

## 8. Offene Punkte

1. **Inhalt der vorgedruckten Aufkleber:** komplette Panel-URL (bequem, aber an die HA-Adresse gebunden) oder nur ein Code (braucht einen Scanner, der die URL ergänzt)? Wer erzeugt die Codes: FreezeKeeper als Bogen oder ein beliebiges Format mit Präfix?
2. **Aufkleber nach der Entnahme:** wiederverwendbar (Code wird frei) oder verbraucht?
3. **Ampel ohne Haltbarkeit:** eigener Zustand „unbekannt“ (grau, mit eigenem Zähler-Attribut) oder Pflicht-Standardkategorie mit großzügigen Werten?
4. **Bestätigte Entnahme:** im Panel (mit Anmeldung) oder auf der Webhook-Seite (GET zeigt, POST bucht)? Soll sie irgendwann Standard werden?
5. **Sorte:** abgeleitet aus den Packungen (Vorschlag) oder eigene Tabelle?
6. **Aufgabenteilung:** wer übernimmt welche Phase?
7. **Code-Eingabe von Hand:** Weil es ohne Drucker kein ＋ gibt (4.0): Braucht man eine Eingabe für Codes ohne Scanner bzw. ohne HTTPS, und wo sitzt sie? Oder reicht der Weg über die native Kamera-App?
8. **Erfassen ganz ohne Code** (ohne Drucker, ohne Aufkleber): Ist das vorgesehen? Die Packung wäre dann nur über die Liste auffindbar. Nach der Entscheidung 4.0 gibt es dafür keinen Einstieg.
9. **Nachdruck für Packungen mit vorhandenem Code** („🖨 Etikett“ in 5.4): Fehlt die Kategorie, steht auf dem Etikett keine Haltbarkeit. Möglich wäre: Druck sperren, „Haltbarkeit unbekannt“ drucken oder vor dem Druck nach der Kategorie fragen.
