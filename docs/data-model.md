# Datenmodell

FreezeKeeper verwendet derzeit eine fortlaufende Zahl zugleich als interne Eintrag-ID und als Nummer auf dem Etikett. Das folgende Modell trennt diese Aufgaben. Es ist ein Entwurf und noch nicht umgesetzt.

| Datensatz | Kennung | Bedeutung |
| --- | --- | --- |
| **Eintrag** | Interne, unveränderliche UUID4 | Ein konkreter eingelagerter Gegenstand mit Ort, Einfrierdatum, Haltbarkeit und Status. |
| **Etikettcode** | Eindeutiger Text, z. B. `FK-000123` | Verweist auf genau einen Eintrag. Ein Eintrag kann mehrere Codes haben, etwa eine bisherige Nummer und einen vorgedruckten Aufkleber. |
| **Produkt** | Eigene interne ID; optional EAN/GTIN | Beschreibt eine Produktsorte. Mehrere Einträge können sich auf dasselbe Produkt beziehen. Selbstgekochtes braucht keine EAN. |

Die UUID dient nur der Verwaltung und steht nicht auf dem Etikett. Der Etikettcode kann vor dem Eintrag gedruckt und beim ersten Erfassen mit ihm verknüpft werden. Ein einmal zugewiesener Code wird nicht für einen anderen Eintrag wiederverwendet.

Ein Produktbarcode identifiziert keine einzelne Packung: Zwei gleiche Packungen haben dieselbe EAN, aber unterschiedliche Eintrag-IDs und Etikettcodes. Beim Scannen einer EAN muss deshalb zwischen einem neuen Eintrag und vorhandenen Einträgen gewählt werden.

## Übergang vom heutigen Modell

Die bisherigen Nummern bleiben als Etikettcodes erhalten; bereits gedruckte Etiketten und ihre Links müssen weiter funktionieren. Jeder bestehende Eintrag erhält zusätzlich eine UUID. Vor der Umstellung muss der Nummernzähler abgesichert werden: Er lässt sich derzeit auf einen schon vergebenen Wert setzen, wodurch ein neuer Eintrag einen vorhandenen überschreiben kann.
