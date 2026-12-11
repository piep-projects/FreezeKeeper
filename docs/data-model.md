# Datenmodell

## Heutiges Modell

FreezeKeeper speichert die folgenden Daten als JSON über Home Assistant:

| Datensatz | Gespeicherte Felder |
| --- | --- |
| **Speicher** | `entries`, `categories`, `freezer_units`, `next_id: Integer` |
| **Kategorie** | `id: Text`, `name: Text`, `min_days: Integer`, `max_days: Integer` |
| **Gefriereinheit** | `id: Text`, `name: Text` |
| **Eintrag** | Siehe Feldliste unten. |

### Eintrag heute

| Feld | Inhalt |
| --- | --- |
| `id: Integer` | Interner Schlüssel, sichtbare Etikettnummer und Kennung im bisherigen QR-Link. |
| `description: Text`, `category_id: Text` | Beschreibung und Kategorie. |
| `portions: Integer` | Portionen pro Eintrag. |
| `package_index: Integer`, `package_total: Integer` | Position und Anzahl gemeinsam angelegter Einträge. Eine eigene Gruppen-ID gibt es nicht. |
| `freezer_unit: Text` | ID der Gefriereinheit; Geräte und Fächer sind nicht getrennt. |
| `frozen_date: Datum`, `mhd_min: Datum`, `mhd_max: Datum` | Einfrierdatum und berechnete Haltbarkeitsgrenzen. |
| `status: active/withdrawn` | Aktiv oder entnommen. |
| `created_at: Zeitpunkt`, `updated_at?: Zeitpunkt`, `withdrawn_at?: Zeitpunkt` | Erfassung, letzte Bearbeitung und Entnahme. |
| `traffic_light: green/orange/red` | Aus Datum und MHD berechnet. |

## Neues Datenformat

Zwei Dateien: `items` enthält alle Einträge mit ihren Codes und ihrem Verlauf; `settings` enthält Zähler und Auswahllisten.

**Regeln:** Englisch, `snake_case`, keine Abkürzungen. Verweise auf eine Auswahlliste enden auf `_id`. Datumsangaben stehen ohne Uhrzeit als `JJJJ-MM-TT` im Objekt `dates`; Zeitpunkte mit Zeitzone. Feste Wertelisten sind kleingeschriebene Texte. Berechnete Werte werden nicht gespeichert. `?` = optional.

### items

```json
{
  "schema_version": 2,
  "items": [
    {
      "id": "6f1c2a9e-3b7d-4e1a-9c55-2d8e4f0a7b13",
      "name": "Gulasch",
      "category_id": "beef_raw",
      "location_id": "chest_freezer",
      "quantity": 2,
      "unit_id": "portion",
      "dates": {
        "stored": "2026-12-01",
        "due_soon": "2027-03-01",
        "best_before": "2027-06-01"
      },
      "status": "active",
      "note": "scharf",
      "gtin": "4008400404127",
      "codes": ["000142"],
      "log": [
        { "action": "added", "at": "2026-12-01T18:04:00+01:00", "user_id": "a1b2c3", "source": "panel" }
      ]
    }
  ]
}
```

| Feld | Beschreibung |
| --- | --- |
| `schema_version` | Version des Datenformats für Migrationen. |
| `items[]` | Liste aller Einträge, auch entnommener. |
| `id` | UUID des Eintrags; unveränderlich, steht nicht auf dem Etikett. |
| `name` | Bezeichnung, z. B. „Gulasch“. |
| `category_id?` | Verweis auf `settings.categories`. |
| `location_id?` | Verweis auf `settings.locations`. |
| `quantity` | Menge als Zahl, auch mit Dezimalstellen, z. B. `2` oder `1.5`. |
| `unit_id` | Verweis auf `settings.units`. |
| `dates` | Daten dieses Eintrags, jeweils `JJJJ-MM-TT`. |
| `dates.stored?` | Tag der Einlagerung: eingefroren, in den Kühlschrank oder ins Regal gestellt. |
| `dates.due_soon?` | Ab diesem Tag „bald fällig“. |
| `dates.best_before?` | Danach „überfällig“. |
| `status` | `active`, `consumed` oder `discarded`. |
| `note?` | Hinweis. |
| `gtin?` | Produktnummer (GTIN: EAN-13, EAN-8, UPC) als Text; in der Oberfläche „EAN / Barcode“. |
| `group_position?` | Position in einer gemeinsam erfassten Gruppe, z. B. 1 in „1/3“. |
| `group_size?` | Größe dieser Gruppe, z. B. 3 in „1/3“. |
| `codes[]` | Etikettcodes dieses Eintrags; jeder Code ist über alle Einträge eindeutig. |
| `log[]` | Verlauf dieses Eintrags, älteste Aktion zuerst. |
| `log[].action` | `added`, `moved`, `edited`, `consumed`, `discarded` oder `undone`. |
| `log[].at` | Zeitpunkt der Aktion. |
| `log[].user_id?` | Home-Assistant-Benutzer. |
| `log[].source?` | Auslöser: `panel`, `scan` oder `service`. |

Nicht gespeichert, sondern abgeleitet: Erfassung und letzte Änderung aus `log`, `expiry_status` (`ok`, `due_soon`, `overdue`, `unknown`) aus heutigem Datum, `dates.due_soon` und `dates.best_before`.

### settings

```json
{
  "schema_version": 2,
  "code_sequence": 142,
  "categories": [
    { "id": "beef_raw", "due_soon_days": 300, "best_before_days": 365 },
    { "id": "wild_roh", "names": { "de": "Wild (roh)", "en": "Game (raw)" }, "due_soon_days": 180, "best_before_days": 270 }
  ],
  "locations": [
    { "id": "chest_freezer", "parent_id": null },
    { "id": "basket_1", "names": { "de": "Korb 1" }, "parent_id": "chest_freezer" }
  ],
  "units": [
    { "id": "portion", "kind": "counted" },
    { "id": "jar", "kind": "counted", "names": { "de": "Glas" }, "names_plural": { "de": "Gläser" } },
    { "id": "kg", "kind": "measured", "symbol": "kg" }
  ]
}
```

| Feld | Beschreibung |
| --- | --- |
| `schema_version` | Version des Datenformats für Migrationen. |
| `code_sequence` | Zuletzt vergebene Etikettnummer; die nächste ist `code_sequence + 1`. |
| `categories[].id` | Fester Textschlüssel, z. B. `beef_raw`; zugleich Übersetzungsschlüssel. |
| `categories[].names?` | Nur eigene Kategorien: Anzeigename je Sprache. |
| `categories[].due_soon_days` | Tage ab Einlagerung bis „bald fällig“. |
| `categories[].best_before_days` | Tage ab Einlagerung bis „überfällig“. |
| `locations[].id` | Fester Textschlüssel, z. B. `chest_freezer`. |
| `locations[].names?` | Nur eigene Orte: Anzeigename je Sprache. |
| `locations[].parent_id?` | Übergeordneter Ort (Gerät → Fach). |
| `units[].id` | Fester Textschlüssel, z. B. `portion` oder `kg`. |
| `units[].kind` | `counted` (gezählt: Portion, Beutel, Glas) oder `measured` (gemessen: kg, g, l). |
| `units[].names?` | Nur eigene gezählte Einheiten: Anzeige im Singular je Sprache. |
| `units[].names_plural?` | Nur eigene gezählte Einheiten: Anzeige im Plural je Sprache. |
| `units[].symbol?` | Nur gemessene Einheiten: internationales Zeichen, z. B. `kg`; ohne Übersetzung und Mehrzahl. |

### Übersetzungen

Die Textschlüssel dienen als feste Werteliste und als Übersetzungsschlüssel, wie in Home Assistant üblich. Mitgelieferte Einträge speichern nur den Schlüssel; ihre Namen stehen in `translations/de.json` und `translations/en.json`:

```json
{
  "category": { "beef_raw": "Rindfleisch (roh)" },
  "location": { "chest_freezer": "Gefriertruhe" },
  "unit": { "portion": { "one": "Portion", "other": "Portionen" } }
}
```

Eigene Einträge haben keine Übersetzungsdatei und tragen ihren Namen in `names`. Ein Schlüssel bleibt nach dem Anlegen unverändert; umbenannt wird nur der Anzeigename.

### Einheiten: Beispiel

Die Menge steht immer in `quantity`; die Einheit sagt nur, was gezählt oder gemessen wird.

```json
"units": [
  { "id": "portion", "kind": "counted" },
  { "id": "kg", "kind": "measured", "symbol": "kg" }
]
```

```json
"items": [
  { "name": "Gulasch", "quantity": 2, "unit_id": "portion" },
  { "name": "Rinderbraten", "quantity": 1.5, "unit_id": "kg" }
]
```

| Eintrag | Anzeige Deutsch | Anzeige Englisch | Woher |
| --- | --- | --- | --- |
| Gulasch | 2 Portionen | 2 portions | Gezählt: Name aus `translations/*.json`, Mehrzahl ab 2. |
| Gulasch mit `quantity: 1` | 1 Portion | 1 portion | Einzahl. |
| Rinderbraten | 1,5 kg | 1.5 kg | Gemessen: Zahl im Format der Sprache, dahinter `symbol`. |

## Migration

### Feldzuordnung

| Bisher | Neu |
| --- | --- |
| `entries` | `items` |
| `entries[].id` | `id` (neue UUID) |
| `entries[].id` | `codes[]` (bisherige Nummer, sechsstellig) |
| `description` | `name` |
| `category_id` | `category_id` |
| `portions` | `quantity` |
| — | `unit_id` = `portion` |
| `package_index` | `group_position` |
| `package_total` | `group_size` |
| `freezer_unit` | `location_id` |
| `freezer_units` | `settings.locations` |
| `categories` | `settings.categories` |
| `categories[].min_days` | `due_soon_days` |
| `categories[].max_days` | `best_before_days` |
| `frozen_date` | `dates.stored` |
| `mhd_min` | `dates.due_soon` |
| `mhd_max` | `dates.best_before` |
| `traffic_light` | entfällt; `expiry_status` wird berechnet |
| `status` | `status` (`withdrawn` → `consumed`) |
| `created_at` | `log[]` mit `action` = `added` |
| `updated_at` | `log[]` mit `action` = `edited` |
| `withdrawn_at` | `log[]` mit `action` = `consumed` |
| `next_id` | `code_sequence` (Wert = `next_id - 1`) |

## Überlegungen

| Entscheidung | Begründung |
| --- | --- |
| Ein Eintrag enthält seine Codes und seinen Verlauf | Alle Angaben zu einer Packung stehen an einer Stelle; das Format bleibt eine einfache JSON-Datei. |
| Interne UUID, getrennt vom Etikettcode | Ein Eintrag bleibt eindeutig, auch wenn sein Etikett fehlt, wechselt oder mehrere Codes trägt. |
| Allgemeine Begriffe (`dates.stored`, `locations`) | Das Format passt für Gefriergerät, Kühlschrank, Vorratsregal oder Keller. |
| `best_before`, `due_soon`, `expiry_status` | Konsolidierte Begriffe. |
| Zwei Haltbarkeitsdaten | Empfehlungen für Gefriergut sind Spannen: `due_soon` markiert den Beginn, `best_before` das Ende. |
| `gtin` für die Produktnummer | GS1-Oberbegriff für EAN und UPC; klar getrennt von den Etikettcodes in `codes[]`. |
| `status` als Text | Der Wert ist in der Datei ohne Nachschlagen lesbar. |
| Zeitpunkte im `log` | Erfassung, Änderung und Entnahme sind Aktionen mit Zeitpunkt und Benutzer; ein versehentlicher Scan lässt sich nachvollziehen und zurücknehmen. |
| `code_sequence` wird gespeichert | Gelöschte oder vorgedruckte Nummern werden nie erneut vergeben, wie bei `AUTO_INCREMENT` in Datenbanken. |
| Textschlüssel für Auswahllisten | Ein Schlüssel wie `beef_raw` ist lesbar, feste Werteliste und Übersetzungsschlüssel wie in Home Assistant (Man könnte auch eine ID/Nummer nehmen). |
| Gezählte und gemessene Einheiten | Gezählte Einheiten brauchen Übersetzung und Mehrzahl, gemessene nur ein internationales Zeichen. |

## Offene Punkte

### Fremde Aufkleber

Vorgedruckte FreezeKeeper-Etiketten sind unter [Etiketten auf Vorrat](print-codes.md) beschrieben. Aufkleber aus anderer Quelle haben ein fremdes Format und gelten beim Scannen als unbekannt. Sollen sie angenommen werden, braucht jede Quelle ein festes Präfix, z. B. `S-000731`, das FreezeKeeper als gültig kennt.

### Herkunft eines Codes

Ein Code kann eine übernommene alte Nummer, ein selbst gedrucktes Etikett oder ein vorgedruckter Aufkleber sein. Wird die Herkunft gespeichert?

- **Nein:** Die Herkunft ergibt sich aus dem Aufbau des Codes, z. B. sechs Ziffern = alte Nummer. Dazu braucht jede Herkunft ein festes Format.
- **Ja:** Jeder Code wird mit seiner Herkunft gespeichert. Eindeutig, aber `codes[]` enthält dann Objekte statt Texte.

### Beginn von „bald fällig“

Ein Eintrag gilt ab einem bestimmten Tag als „bald fällig“. Wird dieser Tag am Eintrag gespeichert?

- **Ja** (`dates.due_soon`): Der Tag lässt sich für jeden Eintrag einzeln ändern.
- **Nein:** Der Tag wird aus Einlagerungstag und Kategorie berechnet. Ändert sich die Kategorie, verschiebt er sich für alle Einträge dieser Kategorie.

### Schlüssel für eigene Auswahlwerte

Legt ein Benutzer eine eigene Kategorie, einen Ort oder eine Einheit an, braucht dieser Wert einen festen Schlüssel. Vorschlag: Der Schlüssel wird aus dem ersten Namen gebildet, z. B. „Wild (roh)“ → `wild_roh`.

### Gemeinsam erfasste Packungen

Werden mehrere Packungen zusammen erfasst, zeigt „1/3“, „2/3“, „3/3“, dass sie zusammengehören. Wird das auch für neue Einträge gespeichert?

- **Ja:** `group_position` und `group_size` werden bei jeder gemeinsamen Erfassung gesetzt.
- **Nein:** Nur übernommene Einträge behalten diese Angabe.

## Später

| Erweiterung | Wann |
| --- | --- |
| Produkte (Sorten wie „Pizza Margherita“) | Wenn Einträge mit derselben `gtin` als eine Sorte geführt werden sollen. Der Name bleibt zusätzlich am Eintrag. |
| Teilentnahme (`log[].quantity`) | Wenn aus einem Eintrag nur ein Teil entnommen wird, z. B. 1 von 4 Portionen. |
| Rücknahme markieren (`log[].undone_at`) | Wenn eine versehentliche Aktion als zurückgenommen markiert werden soll. |
| Etikettvorlagen | Wenn Etiketten aus SVG-Vorlagen erzeugt werden; die Vorlage legt Layout und Größe fest. |
| Druckaufträge | Wenn Etiketten gesammelt oder an verschiedene Drucker geschickt werden. |
| Gerät am Lagerort (`locations[].ha_device_id`) | Um z. B. die Temperatur der Gefriertruhe aus Home Assistant beim Ort anzuzeigen. |
| Import | Beim Umzug auf eine neue Home-Assistant-Instanz. Option „Alte Codes übernehmen“: **Ja** – Codes bleiben unverändert, `code_sequence` steigt mindestens auf die höchste übernommene Nummer; enthält das Ziel schon Einträge, warnt FreezeKeeper, dass Codes überschrieben werden können. **Nein** – jeder Eintrag erhält den nächsten freien Code, die Etiketten werden neu gedruckt. |
