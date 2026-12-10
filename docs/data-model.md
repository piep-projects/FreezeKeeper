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
| `traffic_light: green/orange/red` | Beim Speichern aus Datum und MHD berechnet; beim Laden wird der gespeicherte Wert nicht verwendet. |

`next_id` vergibt neue Eintrag-IDs und kann derzeit auf einen bereits vergebenen Wert gesetzt werden.

## Zielmodell

Vorschlag für flexibleres Modell: Ein **Produkt** beschreibt eine Sorte; ein **Eintrag** beschreibt genau eine eingelagerte Einheit.

`?` kennzeichnet optionale Felder. Alle internen `id`-Felder sind UUID4. Ein Datum enthält keine Uhrzeit; Zeitpunkte werden mit Zeitzone gespeichert.

### Bestand

| Datensatz | Felder | Beziehung |
| --- | --- | --- |
| **Produkt** | `id: UUID`, `name: Text`, `category_id?: UUID` | Wiederverwendbare Beschreibung, auch für Selbstgekochtes ohne Barcode. Ein Produkt kann viele Einträge haben. |
| **Produktcode** | `kind: Text`, `value: Text`, `product_id: UUID` | EAN/GTIN oder ein anderer Barcode verweist auf ein Produkt. Der Code führt damit zu allen Einträgen dieses Produkts. |
| **Kategorie** | `id: UUID`, `name: Text`, `min_days: Integer`, `max_days: Integer` | Liefert Standardwerte für neue Einträge. |
| **Lagerort** | `id: UUID`, `name: Text`, `kind: Gefriergerät/Fach`, `parent_id?: UUID`, `ha_device_ref?: Text` | Gefriergerät und darunter Fächer oder Schubladen. Ein Eintrag kann auf seinen aktuellen Ort verweisen. |
| **Einlagerung** | `id: UUID`, `created_at: Zeitpunkt` | Fasst künftig gemeinsam erfasste Einträge zusammen. `1/3` ergibt sich aus den Einträgen dieser Gruppe. |

#### Eintrag

Ein Eintrag ist eine physische Einheit im Bestand.

| Feld | Inhalt |
| --- | --- |
| `id: UUID` | Unveränderlicher interner Schlüssel. |
| `product_id: UUID` | Produkt; beim Erfassen eines neuen Namens kann zugleich ein Produkt angelegt werden. |
| `intake_id?: UUID`, `intake_position?: Integer` | Gemeinsame Einlagerung und Position innerhalb dieser Gruppe. |
| `package_index?: Integer`, `package_total?: Integer` | Bisherige Gruppierungsangaben und Anzeige `x/y` für alte Einträge ohne `intake_id`. |
| `location_id?: UUID` | Aktueller Lagerort. |
| `description?: Text`, `quantity?: Zahl`, `unit?: Text` | Abweichende Beschreibung und Menge dieser Einheit. |
| `category_id?: UUID`, `frozen_on?: Datum`, `mhd_min?: Datum`, `mhd_max?: Datum` | Kategorie und konkrete Haltbarkeitsdaten dieses Eintrags. |
| `state: Integer` | `1` = aktiv, `2` = entnommen; weitere Zustände können eigene Zahlencodes erhalten. |
| `shelf_life_status: Text` (berechnet) | Haltbarkeitsstatus aus dem heutigen Datum und den MHD-Grenzen; ohne MHD unbekannt. |
| `created_at: Zeitpunkt`, `updated_at?: Zeitpunkt`, `withdrawn_at?: Zeitpunkt` | Erfassung, letzte Änderung und Entnahme. |

Die Beschreibung eines Eintrags kann vom Produktnamen abweichen. Menge und Einheit beschreiben den Inhalt dieser Einheit, zum Beispiel `500 g`, `2 Portionen` oder `1 Stück`. Ein Eintrag kann ohne Kategorie, Ort oder Haltbarkeitsdaten erfasst und/oder später ergänzt werden.

`created_at` hält den Zeitpunkt der Erfassung fest, das **Einfrierdatum** den tatsächlichen Tag des Einfrierens. `updated_at` und `withdrawn_at` beschreiben spätere Änderungen am Datensatz. Die MHD-Grenzen werden beim Erfassen aus Kategorie und Einfrierdatum vorgeschlagen, können pro Eintrag angepasst werden.

### Codes und Etiketten

| Datensatz | Felder | Beziehung |
| --- | --- | --- |
| **Eintragcode** | `kind: Text`, `value: Text` (eindeutig), `entry_id?: UUID` (eindeutig), `reserved_at: Zeitpunkt`, `assigned_at?: Zeitpunkt` | Ein Eintrag hat höchstens einen Etikettcode. Vorgedruckte Codes können zunächst ohne `entry_id` vorliegen und beim Erfassen zugeordnet werden. |
| **Etikettvorlage** | `id: UUID`, `version: Integer`, `name: Text`, `svg: Datei`, `fonts: Dateien` | Legt das Layout fest; die Daten stammen aus Eintrag, Produkt und Code. |
| **Etikettdatei** | `id: UUID`, `entry_id: UUID`, `code_value: Text`, `template_id: UUID`, `template_version: Integer`, `image: Datei`, `created_at: Zeitpunkt` | Speichert die tatsächlich erzeugte Fassung für Vorschau, späteren Druck und Nachdruck. |
| **Druckauftrag** | `id: UUID`, `output: Text`, `state: Integer` (`1` vorgemerkt, `2` gesendet, `3` fehlgeschlagen), `created_at: Zeitpunkt`, `updated_at?: Zeitpunkt` | Verweist auf eine oder mehrere Etikettdateien. |
| **Druckposition** | `print_job_id: UUID`, `label_id: UUID`, `copies: Integer` | Ordnet einem Druckauftrag die auszugebenden Etikettdateien zu. |
| **Nummernzähler** | `next_label_number: Integer` | Vergibt fortlaufende Etikettnummern unabhängig von der Eintrag-ID. |

Die interne `Eintrag.id` ist unveränderlich und erscheint nicht auf dem Etikett. Jeder zugewiesene Etikettcode verweist auf genau einen Eintrag und wird nach einer Entnahme nicht neu vergeben. Beim Scannen einer EAN kann ein weiterer Eintrag angelegt oder einer der vorhandenen ausgewählt werden.

Der Bestand zählt aktive Einträge. Die angezeigte Tageszahl ergibt sich aus dem heutigen Datum und den MHD-Grenzen; die Farbe ist nur Darstellung.

Der Status eines Gefriergeräts/Tiefkühltruhe kann aus Home Assistant angezeigt werden (sofern es eine Integration gibt ;))

### Beispiel

Ein Produkt „Pizza Margherita“ hat einen EAN-Code. Zwei Packungen davon sind zwei Einträge mit verschiedenen UUIDs und Etikettcodes. Sie können in unterschiedlichen Fächern liegen und verschiedene Einfrierdaten haben. Ein Scan der EAN findet das Produkt und beide Einträge; ein Scan eines Etikettcodes findet genau einen Eintrag.

## Feldnamen im Vergleich

| Bereich | Bisher | Ziel | Zusätzlich (bisher nicht vorhanden) |
| --- | --- | --- | --- |
| Eintrag und Etikettcode | `entries[].id` | `Eintrag.id` (UUID), `Eintragcode.value` (bisherige Nummer) | `Eintragcode.kind`, `entry_id`, `reserved_at`, `assigned_at` |
| Beschreibung | `description` | `Produkt.name` | `Produkt.id`, `Eintrag.product_id`, `Eintrag.description?` |
| Kategorie | `category_id` | `Eintrag.category_id` (UUID) | `Produkt.category_id?` |
| Menge | `portions` | `quantity` | `unit` |
| Gemeinsame Erfassung | `package_index`, `package_total` | unverändert für bisherige Einträge | `Einlagerung.id`, `Einlagerung.created_at`, `Eintrag.intake_id?`, `intake_position?` |
| Lagerort | `freezer_unit` | `location_id` (UUID) | `Lagerort.kind`, `parent_id?`, `ha_device_ref?` |
| Einfrierdatum | `frozen_date` | `frozen_on` | — |
| Haltbarkeit | `mhd_min`, `mhd_max`, `traffic_light` | `mhd_min`, `mhd_max`, `shelf_life_status` (berechnet) | — |
| Zustand | `status` | `state` | — |
| Zeitpunkte | `created_at`, `updated_at?`, `withdrawn_at?` | unverändert | — |
| Nummernvergabe | `next_id` | `next_label_number` | — |
| Kategorien | `categories[].id`, `name`, `min_days`, `max_days` | gleiche Namen; `id` wird UUID | — |
| Lagerorte | `freezer_units[].id`, `name` | `Lagerort.id`, `name`; `id` wird UUID | — |
| Produktbarcodes | — | — | `Produktcode.kind`, `value`, `product_id` |
| Etikettvorlage | — | — | `id`, `version`, `name`, `svg`, `fonts` |
| Etikettdatei | — | — | `id`, `entry_id`, `code_value`, `template_id`, `template_version`, `image`, `created_at` |
| Druckauftrag | — | — | `id`, `output`, `state`, `created_at`, `updated_at?` |
| Druckposition | — | — | `print_job_id`, `label_id`, `copies` |

## Migration vom heutigen Modell

| Bisher | Ziel |
| --- | --- |
| `categories`: `id`, `name`, `min_days`, `max_days` | Kategorie mit neuer UUID; Name und Haltbarkeit bleiben erhalten. Die bisherigen Text-IDs werden auf die neuen UUIDs abgebildet. |
| `freezer_units`: `id`, `name` | Lagerorte mit neuer UUID und gleichem Namen. Gefriergerät und Fach werden nicht automatisch aus dem Namen abgeleitet. |
| `entries[].id` | Neue Eintrag-UUID und Eintragcode `kind=legacy_fk` mit der bisherigen Nummer. Alte QR-Links mit `?id=` lösen weiterhin diese Nummer auf. |
| `description` | Produktname. Zunächst entsteht pro bisherigem Eintrag ein Produkt; gleiche Namen werden nicht ungeprüft zusammengelegt. |
| `category_id`, `freezer_unit` | `category_id` und `location_id` mit den zugeordneten UUIDs. |
| `portions` | `quantity` mit der Einheit `Portionen`. |
| `package_index`, `package_total` | Unverändert am Eintrag erhalten. `intake_id` bleibt für alte Einträge zunächst leer. |
| `frozen_date`, `mhd_min`, `mhd_max` | `frozen_date` → `frozen_on`; `mhd_min` und `mhd_max` bleiben erhalten. |
| `status` | `active` → `state=1`; `withdrawn` → `state=2`. |
| `created_at`, `updated_at`, `withdrawn_at` | Erhalten; Zeitpunkte ohne Zeitzone werden mit der bisherigen Home-Assistant-Zeitzone interpretiert. |
| `traffic_light` | Wird nicht übernommen. `shelf_life_status` wird aus aktuellem Datum und MHD neu berechnet. |
| `next_id` | `next_label_number`; mindestens eins höher als jede bereits vergebene Nummer. |
| Vorhandene PNG-Etiketten | Dateien und Links bleiben erhalten. |
