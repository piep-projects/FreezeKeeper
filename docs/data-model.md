# Datenmodell

Dieses Zielmodell beschreibt die fachlichen Daten von FreezeKeeper, unabhängig davon, ob sie später in JSON oder einer Datenbank gespeichert werden. Ein **Produkt** beschreibt eine Sorte; ein **Eintrag** beschreibt genau eine eingelagerte Einheit. Mehrere Einträge können dasselbe Produkt haben, aber unterschiedliche Orte, Mengen, Daten und Etiketten.

`?` kennzeichnet optionale Felder. Alle internen `id`-Felder sind UUID4. Ein Datum enthält keine Uhrzeit; Zeitpunkte werden mit Zeitzone gespeichert.

## Bestand

| Datensatz | Felder | Beziehung |
| --- | --- | --- |
| **Produkt** | `id: UUID`, `name: Text`, `category_id?: UUID` | Wiederverwendbare Beschreibung, auch für Selbstgekochtes ohne Barcode. Ein Produkt kann viele Einträge haben. |
| **Produktcode** | `kind: Text`, `value: Text`, `product_id: UUID` | EAN/GTIN oder ein anderer Barcode verweist auf ein Produkt. Der Code führt damit zu allen Einträgen dieses Produkts. |
| **Kategorie** | `id: UUID`, `name: Text`, `min_days: Integer`, `max_days: Integer` | Liefert Standardwerte für neue Einträge. |
| **Lagerort** | `id: UUID`, `name: Text`, `kind: Gefriergerät/Fach`, `parent_id?: UUID`, `ha_device_ref?: Text` | Gefriergerät und darunter Fächer oder Schubladen. Ein Eintrag kann auf seinen aktuellen Ort verweisen. |
| **Einlagerung** | `id: UUID`, `created_at: Zeitpunkt` | Fasst gemeinsam erfasste Einträge zusammen. `1/3` ergibt sich aus den Einträgen dieser Gruppe. |

### Eintrag

Ein Eintrag ist eine physische Einheit im Bestand. Seine Angaben können unabhängig von anderen Einträgen derselben Einlagerung geändert werden.

| Feld | Inhalt |
| --- | --- |
| `id: UUID` | Unveränderlicher interner Schlüssel. |
| `product_id: UUID` | Produkt; beim Erfassen eines neuen Namens kann zugleich ein Produkt angelegt werden. |
| `intake_id?: UUID`, `intake_position?: Integer` | Gemeinsame Einlagerung und Position innerhalb dieser Gruppe. |
| `location_id?: UUID` | Aktueller Lagerort. |
| `description?: Text`, `quantity?: Zahl`, `unit?: Text` | Abweichende Beschreibung und Menge dieser Einheit. |
| `category_id?: UUID`, `frozen_on?: Datum`, `mhd_min?: Datum`, `mhd_max?: Datum` | Kategorie und konkrete Haltbarkeitsdaten dieses Eintrags. |
| `state: aktiv/entnommen` | Ob der Eintrag zum Bestand zählt. |
| `created_at: Zeitpunkt`, `updated_at?: Zeitpunkt`, `withdrawn_at?: Zeitpunkt` | Erfassung, letzte Änderung und Entnahme. |

Die Beschreibung eines Eintrags kann vom Produktnamen abweichen. Menge und Einheit beschreiben den Inhalt dieser Einheit, zum Beispiel `500 g`, `2 Portionen` oder `1 Stück`. Ein Eintrag darf zunächst ohne Kategorie, Ort oder Haltbarkeitsdaten erfasst und später ergänzt werden.

`created_at` hält den Zeitpunkt der Erfassung fest, das **Einfrierdatum** den tatsächlichen Tag des Einfrierens. `updated_at` und `withdrawn_at` beschreiben spätere Änderungen. Die MHD-Grenzen werden beim Erfassen aus Kategorie und Einfrierdatum vorgeschlagen, können pro Eintrag angepasst werden und bleiben als konkrete Daten am Eintrag gespeichert. Eine spätere Änderung der Kategorie-Regel ändert vorhandene MHD-Daten nicht ungefragt.

## Codes und Etiketten

| Datensatz | Felder | Beziehung |
| --- | --- | --- |
| **Eintragcode** | `kind: Text`, `value: Text`, `entry_id?: UUID`, `reserved_at: Zeitpunkt`, `assigned_at?: Zeitpunkt` | Ein Etikettcode verweist auf genau einen Eintrag. Vorgedruckte Codes können zunächst ohne `entry_id` vorliegen und beim Erfassen zugeordnet werden. Ein Eintrag kann mehrere Codes haben. |
| **Etikettvorlage** | `id: UUID`, `version: Integer`, `name: Text`, `svg: Datei`, `fonts: Dateien` | Legt das Layout fest; die Daten stammen aus Eintrag, Produkt und Code. |
| **Etikettdatei** | `id: UUID`, `entry_id: UUID`, `code: Text`, `template_id: UUID`, `template_version: Integer`, `image: Datei`, `created_at: Zeitpunkt` | Speichert die tatsächlich erzeugte Fassung für Vorschau, späteren Druck und Nachdruck. Neue Fassungen ersetzen ältere nicht. |
| **Druckauftrag** | `id: UUID`, `output: Text`, `state: vorgemerkt/gesendet/fehlgeschlagen`, `created_at: Zeitpunkt`, `updated_at?: Zeitpunkt` | Verweist auf eine oder mehrere Etikettdateien. |
| **Druckposition** | `print_job_id: UUID`, `label_id: UUID`, `copies: Integer` | Ordnet einem Druckauftrag die auszugebenden Etikettdateien zu. |
| **Bestandsereignis** | `id: UUID`, `entry_id: UUID`, `kind: Text`, `occurred_at: Zeitpunkt`, `details: Daten` | Hält Einlagern, Verschieben, Bearbeiten und Entnehmen nachvollziehbar fest. |

Die interne `Eintrag.id` ist unveränderlich und erscheint nicht auf dem Etikett. Der lesbare Etikettcode bleibt ebenfalls eindeutig und wird nach einer Entnahme nicht einem anderen Eintrag zugewiesen. Neue Etikettcodes erhalten ein eigenes Präfix, damit sie sich von Produktbarcodes unterscheiden. Beim Scannen einer EAN kann ein weiterer Eintrag angelegt oder einer der vorhandenen ausgewählt werden.

Der Bestand und der Haltbarkeitsstatus sind Auswertungen: Der Bestand zählt aktive Einträge, der Status vergleicht das heutige Datum mit den MHD-Grenzen. Diese Werte brauchen keine zweite, unabhängig gepflegte Kopie.

Interne IDs und Verweise bleiben stabil, auch wenn Namen geändert werden. `(kind, value)` ist bei Produktcodes und Eintragcodes jeweils eindeutig; Mengen sind positiv und die untere Haltbarkeitsgrenze liegt nicht nach der oberen. Einlagerung und zugehörige Einträge sowie ein Druckauftrag mit seinen Positionen werden jeweils gemeinsam gespeichert. Ein Bestandsereignis wird nachträglich nicht umgeschrieben.

Der Status eines Gefriergeräts kann aus Home Assistant angezeigt werden. Die Verknüpfung gehört zum Lagerort; aktuelle Messwerte werden nicht auf jeden Eintrag kopiert.

## Beispiel

Ein Produkt „Pizza Margherita“ hat einen EAN-Code. Zwei Packungen davon sind zwei Einträge mit verschiedenen UUIDs und Etikettcodes. Sie können in unterschiedlichen Fächern liegen und verschiedene Einfrierdaten haben. Ein Scan der EAN findet das Produkt und beide Einträge; ein Scan eines Etikettcodes findet genau einen Eintrag.

## Übergang vom heutigen Modell

Heute dient eine fortlaufende Zahl zugleich als interner Schlüssel und Etikettnummer. Bei der Umstellung erhält jeder vorhandene Eintrag eine UUID; die bisherige Nummer bleibt als Eintragcode erhalten. Bereits gedruckte Etiketten und ihre Links müssen weiter funktionieren. Der aktuelle Nummernzähler muss vorher abgesichert werden, damit eine neu vergebene Nummer keinen vorhandenen Eintrag überschreibt.
