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

Dieses Zielmodell beschreibt die fachlichen Daten von FreezeKeeper, unabhängig davon, ob sie später in JSON oder einer Datenbank gespeichert werden. Ein **Produkt** beschreibt eine Sorte; ein **Eintrag** beschreibt genau eine eingelagerte Einheit. Mehrere Einträge können dasselbe Produkt haben, aber unterschiedliche Orte, Mengen, Daten und Etiketten.

`?` kennzeichnet optionale Felder. Alle internen `id`-Felder sind UUID4. Ein Datum enthält keine Uhrzeit; Zeitpunkte werden mit Zeitzone gespeichert.

### Bestand

| Datensatz | Felder | Beziehung |
| --- | --- | --- |
| **Produkt** | `id: UUID`, `name: Text`, `category_id?: UUID` | Wiederverwendbare Beschreibung, auch für Selbstgekochtes ohne Barcode. Ein Produkt kann viele Einträge haben. |
| **Produktcode** | `kind: Text`, `value: Text`, `product_id: UUID` | EAN/GTIN oder ein anderer Barcode verweist auf ein Produkt. Der Code führt damit zu allen Einträgen dieses Produkts. |
| **Kategorie** | `id: UUID`, `name: Text`, `min_days: Integer`, `max_days: Integer` | Liefert Standardwerte für neue Einträge. |
| **Lagerort** | `id: UUID`, `name: Text`, `kind: Gefriergerät/Fach`, `parent_id?: UUID`, `ha_device_ref?: Text` | Gefriergerät und darunter Fächer oder Schubladen. Ein Eintrag kann auf seinen aktuellen Ort verweisen. |
| **Einlagerung** | `id: UUID`, `created_at: Zeitpunkt` | Fasst gemeinsam erfasste Einträge zusammen. `1/3` ergibt sich aus den Einträgen dieser Gruppe. |

#### Eintrag

Ein Eintrag ist eine physische Einheit im Bestand. Seine Angaben können unabhängig von anderen Einträgen derselben Einlagerung geändert werden.

| Feld | Inhalt |
| --- | --- |
| `id: UUID` | Unveränderlicher interner Schlüssel. |
| `product_id: UUID` | Produkt; beim Erfassen eines neuen Namens kann zugleich ein Produkt angelegt werden. |
| `intake_id?: UUID`, `intake_position?: Integer` | Gemeinsame Einlagerung und Position innerhalb dieser Gruppe. |
| `location_id?: UUID` | Aktueller Lagerort. |
| `description?: Text`, `quantity?: Zahl`, `unit?: Text` | Abweichende Beschreibung und Menge dieser Einheit. |
| `category_id?: UUID`, `frozen_on?: Datum`, `mhd_min?: Datum`, `mhd_max?: Datum` | Kategorie und konkrete Haltbarkeitsdaten dieses Eintrags. |
| `state: Integer` | `1` = aktiv, `2` = entnommen; weitere Zustände können eigene Zahlencodes erhalten. |
| `created_at: Zeitpunkt`, `updated_at?: Zeitpunkt`, `withdrawn_at?: Zeitpunkt` | Erfassung, letzte Änderung und Entnahme. |

Die Beschreibung eines Eintrags kann vom Produktnamen abweichen. Menge und Einheit beschreiben den Inhalt dieser Einheit, zum Beispiel `500 g`, `2 Portionen` oder `1 Stück`. Ein Eintrag kann ohne Kategorie, Ort oder Haltbarkeitsdaten erfasst und/oder später ergänzt werden.

`created_at` hält den Zeitpunkt der Erfassung fest, das **Einfrierdatum** den tatsächlichen Tag des Einfrierens. `updated_at` und `withdrawn_at` beschreiben spätere Änderungen am Datensatz. Die MHD-Grenzen werden beim Erfassen aus Kategorie und Einfrierdatum vorgeschlagen, können pro Eintrag angepasst werden.

### Codes und Etiketten

| Datensatz | Felder | Beziehung |
| --- | --- | --- |
| **Eintragcode** | `kind: Text`, `value: Text`, `entry_id?: UUID`, `reserved_at: Zeitpunkt`, `assigned_at?: Zeitpunkt` | Ein Etikettcode verweist auf genau einen Eintrag. Vorgedruckte Codes können zunächst ohne `entry_id` vorliegen und beim Erfassen zugeordnet werden. Ein Eintrag kann mehrere Codes haben. |
| **Etikettvorlage** | `id: UUID`, `version: Integer`, `name: Text`, `svg: Datei`, `fonts: Dateien` | Legt das Layout fest; die Daten stammen aus Eintrag, Produkt und Code. |
| **Etikettdatei** | `id: UUID`, `entry_id: UUID`, `code: Text`, `template_id: UUID`, `template_version: Integer`, `image: Datei`, `created_at: Zeitpunkt` | Speichert die tatsächlich erzeugte Fassung für Vorschau, späteren Druck und Nachdruck. |
| **Druckauftrag** | `id: UUID`, `output: Text`, `state: Integer` (`1` vorgemerkt, `2` gesendet, `3` fehlgeschlagen), `created_at: Zeitpunkt`, `updated_at?: Zeitpunkt` | Verweist auf eine oder mehrere Etikettdateien. |
| **Druckposition** | `print_job_id: UUID`, `label_id: UUID`, `copies: Integer` | Ordnet einem Druckauftrag die auszugebenden Etikettdateien zu. |

Die interne `Eintrag.id` ist unveränderlich und erscheint nicht auf dem Etikett. Der lesbare Etikettcode bleibt ebenfalls eindeutig und wird nach einer Entnahme nicht einem anderen Eintrag zugewiesen. Neue Etikettcodes erhalten ein eigenes Präfix, damit sie sich von Produktbarcodes unterscheiden. Beim Scannen einer EAN kann ein weiterer Eintrag angelegt oder einer der vorhandenen ausgewählt werden.

Der Bestand und der Haltbarkeitsstatus sind Auswertungen: Der Bestand zählt aktive Einträge, der Status vergleicht das heutige Datum mit den MHD-Grenzen.

Der Status eines Gefriergeräts/Tiefkühltruhe kann aus Home Assistant angezeigt werden (sofern es eine Integration gibt ;))

### Beispiel

Ein Produkt „Pizza Margherita“ hat einen EAN-Code. Zwei Packungen davon sind zwei Einträge mit verschiedenen UUIDs und Etikettcodes. Sie können in unterschiedlichen Fächern liegen und verschiedene Einfrierdaten haben. Ein Scan der EAN findet das Produkt und beide Einträge; ein Scan eines Etikettcodes findet genau einen Eintrag.

## Migration vom heutigen Modell

| Bisher | Ziel |
| --- | --- |
| `categories`: `id`, `name`, `min_days`, `max_days` | Kategorie mit neuer UUID; Name und Haltbarkeit bleiben erhalten. Die bisherigen Text-IDs werden auf die neuen UUIDs abgebildet. |
| `freezer_units`: `id`, `name` | Lagerorte mit neuer UUID und gleichem Namen. Gefriergerät und Fach werden nicht automatisch aus dem Namen abgeleitet. |
| `entries[].id` | Neue Eintrag-UUID und Eintragcode `kind=legacy_fk` mit der bisherigen Nummer. Alte QR-Links mit `?id=` lösen weiterhin diese Nummer auf. |
| `description` | Produktname. Zunächst entsteht pro bisherigem Eintrag ein Produkt; gleiche Namen werden nicht ungeprüft zusammengelegt. |
| `category_id`, `freezer_unit` | Verweise auf die zugeordneten Kategorie- und Lagerort-UUIDs. |
| `portions` | `quantity` mit der Einheit `Portionen`. |
| `package_index`, `package_total` | Einlagerungsgruppe und Position, wenn die Gruppe anhand der alten Daten vollständig und eindeutig rekonstruierbar ist. |
| `frozen_date`, `mhd_min`, `mhd_max` | Als konkrete Daten auf dem Eintrag erhalten. |
| `status` | `active` → `state=1`; `withdrawn` → `state=2`. |
| `created_at`, `updated_at`, `withdrawn_at` | Erhalten; Zeitpunkte ohne Zeitzone werden mit der bisherigen Home-Assistant-Zeitzone interpretiert. |
| `traffic_light` | Aus aktuellem Datum und MHD neu berechnet. |
| `next_id` | Zähler für neue Etikettnummern; mindestens eins höher als jede bereits vergebene Nummer. |

Eine nicht eindeutig rekonstruierbare Einlagerungsgruppe stoppt die Migration zur Klärung; ihre `package_index`- und `package_total`-Werte werden nicht verworfen. Vor der Umstellung wird der bisherige Speicher gesichert. Vorhandene PNGs und bereits gedruckte Links bleiben erreichbar.
