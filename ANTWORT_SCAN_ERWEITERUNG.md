Hi,

danke für dein Interesse und den durchdachten Vorschlag! Eine optionale Scan-Erweiterung ohne Etikettendrucker ist als Pull Request willkommen. Weil sie an einigen Grundannahmen von FreezeKeeper rührt (Datenmodell, ID-Vergabe, Sicherheitsmodell des Webhooks), würde ich dich bitten, **vor dem Code ein kurzes Konzept** (Issue oder Markdown im PR) zu skizzieren. Dann können wir die Eckpunkte klären, bevor du Arbeit in die Umsetzung steckst.

## Vorgaben

1. **Optional und rückwärtskompatibel.** Die Erweiterung ist abschaltbar. Der Brother-Druckablauf und alle bereits gedruckten Etiketten (QR-Code mit `…/api/webhook/<webhook_id>?id=<ID>`) funktionieren unverändert weiter.
2. **Erfassen und Bearbeiten nur angemeldet.** Der Entnahme-Webhook ist bewusst ohne Anmeldung erreichbar und verlässt sich auf das Heimnetz (siehe FDS, Nicht-funktionale Anforderungen). Für eine Entnahme ist das vertretbar, für das Anlegen und Ändern von Einträgen nicht. Die Scan-Oberfläche sollte daher hinter der HA-Anmeldung liegen (z. B. im Panel `/freezekeeper`) und über die bestehende WebSocket-/Service-Schnittstelle arbeiten.
3. **Kamera braucht HTTPS.** Browser geben die Kamera (`getUserMedia`) nur in einem sicheren Kontext frei. Wer HA im Heimnetz per `http://` aufruft, kann im Panel nicht scannen. Bitte beschreibe, wie dein Ablauf damit umgeht (z. B. Hinweis + Rückfall auf die native Kamera-App oder manuelle Eingabe).
4. **Bestätigte Entnahme.** Gern: Der Scan zeigt den Eintrag an, gebucht wird erst nach ausdrücklicher Bestätigung (also kein Buchen mehr per einfachem GET). Ob das künftig auch für die bestehenden Etiketten gelten soll, würde ich gern gemeinsam festlegen.
5. **Datenmodell sauber migrieren.** Wenn Angaben wie Kategorie/Haltbarkeit später ergänzt werden können, werden `mhd_min`/`mhd_max` optional. Das betrifft Ampellogik, Zähler-Sensoren und Widget (eigener Zustand „Haltbarkeit unbekannt"?). Bestehende Daten müssen ohne Eingriff weiterlaufen.
6. **Keine Pflicht zu externen Diensten.** Ein Produkt-Lookup für EAN-Barcodes (z. B. Open Food Facts) höchstens als ausdrücklich einzuschaltende Option.
7. **Dokumentation mitziehen.** FDS (`FDS.md`), Handbuch (`HANDBUCH.md`) und README werden im selben PR aktualisiert. Bitte beschreibe auch kurz, wie du gegen eine echte HA-Instanz getestet hast.

## Offene Fragen für dein Konzept

**Vorgedruckte Aufkleber.** Heute vergibt FreezeKeeper die ID erst beim Anlegen (fortlaufender Zähler), und der QR-Code enthält die komplette Webhook-URL mit der geheimen `webhook_id`. Was steht bei dir auf dem Aufkleber, und wie wird ein noch unbenutzter Aufkleber einem Eintrag zugeordnet (Zuordnungstabelle Aufkleber-Code → Eintrag, vorab reservierter ID-Bereich, …)? Was passiert, wenn ein Aufkleber nach der Entnahme wiederverwendet wird?

**Mehrere gleiche Packungen, z. B. 10 Stück.** Heute entstehen bei „Packungen: 10" zehn eigene Einträge mit je eigener ID und eigenem Etikett (1/10 … 10/10), die einzeln entnommen werden. Wie soll das ohne Drucker aussehen? Denkbar wären etwa:
- zehn Aufkleber, die nacheinander gescannt werden (Serien-Scan) – das Modell „ein Eintrag pro Packung" bleibt erhalten;
- ein Aufkleber für die ganze Charge mit Stückzahl, die bei jeder Entnahme herunterzählt – das wäre eine Änderung am Datenmodell.

**Produkt-Barcodes (EAN).** Zehn gleiche Pizzen tragen denselben Barcode, ein Scan trifft also keinen eindeutigen Eintrag. Wie wird bei der Entnahme die Packung gewählt (Auswahlliste, älteste zuerst, …)? Und passt das zu deiner Lösung für mehrere gleiche Packungen?

Wenn das Konzept steht, schaue ich es mir gern an. Danke dir schon mal!
