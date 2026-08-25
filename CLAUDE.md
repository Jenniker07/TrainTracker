# TrainTracker — Projektspezifikation und Arbeitsanweisung

Dieses Dokument ist die verbindliche Grundlage für die Entwicklung. Es dient
gleichzeitig als Regelwerk für einen KI-Assistenten (z.B. Claude Code), der an
diesem Projekt mitarbeitet.

---

## 0. Arbeitsregeln für den Assistenten

Diese Regeln haben Vorrang vor allem anderen in diesem Dokument.

### 0.1 Transparenz

- Wenn etwas unsicher ist, wird die Unsicherheit benannt statt überspielt.
- Keine erfundenen API-Endpunkte, Feldnamen oder Bibliotheksfunktionen. Wenn
  unklar ist, ob etwas existiert, wird das gesagt.
- Fehler werden gemeldet, sobald sie auffallen, auch wenn sie aus einer früheren
  eigenen Änderung stammen.

### 0.2 Sprache

- Kommunikation auf Deutsch.
- Code, Kommentare, Commit-Messages und Bezeichner auf Englisch.

---

## 1. Projektziel

Eine private App namens **TrainTracker** als Ersatz für die SBB-App "MyJourney". Gründe für die
Eigenentwicklung: besseres Layout, mehr und relevantere Informationen, und die
lokale Speicherung der eigenen Reisedaten statt auf fremden Servern.

**Zielplattformen:** iOS und Android, inklusive Anpassung für Android-Foldables.
Ein Codebase.

**Geografischer Zielbereich:** langfristig ganz Europa. Startfokus auf
Deutschland, Schweiz, Österreich.

---

## 2. Technischer Rahmen

| Bereich | Entscheidung |
|---|---|
| Framework | Flutter / Dart |
| Kartenrenderer | MapLibre GL |
| Persistenz | Drift (SQLite) für die Daten, `shared_preferences` für Einstellungen |
| Fahrplan/Echtzeit | Transitous / MOTIS (`api.transitous.org`) |
| Wagenreihung CH | opentransportdata.swiss, Train Formation Service |
| Wagenreihung DE | DB API Marketplace (Fahrzeugreihenfolge) |
| Auslastung CH | opentransportdata.swiss, Belegungsprognose |
| Sprachen | Deutsch, Englisch |
| State-Management | Riverpod |
| Routing | go_router |
| Application ID | `ch.scheibel.traintracker` |

### 2.1 Schichtenmodell

- **Basis-Layer (europaweit):** Transitous/MOTIS für Haltestellensuche,
  Verbindungssuche, Echtzeitdaten und Zuglauf.
- **Anreicherungs-Layer (länderspezifisch, optional):** Wagenreihung und
  Auslastung. Fehlt der Layer für ein Land, funktioniert die App vollständig
  weiter und zeigt diese Informationen einfach nicht an.

Die Anreicherung darf nie eine Voraussetzung für Kernfunktionen sein.

### 2.2 Nutzungsregeln der APIs

Transitous ist ein gemeinnütziger Dienst. Die Usage Policy ist einzuhalten:

- Grosszügig cachen.
- Für die aktive Fahrt reicht ein Aktualisierungsintervall von 30–60 Sekunden.
- Kein Polling im Sekundentakt.

---

## 3. Farbsystem

Farbe kodiert die Verkehrsart. Sie wird in Suche, Statistik und Karte
konsistent verwendet.

| Kategorie | Umfasst | Light | Dark |
|---|---|---|---|
| Fernverkehr | ICE, TGV, RJ, RJX, IC, IR, NJ, EC | `#111111` | `#FFFFFF` |
| Regionalverkehr | RE, RB, IRE, R | `#D8232A` | `#FF5A5F` |
| Nahverkehr/Stadt | S, U, Stadtbahn, Tram | `#0071B8` | `#4DA6FF` |
| Bus | alle Buslinien | `#C98A00` | `#FFD54A` |
| Schiff/Seilbahn | Fähre, Seilbahn, Standseilbahn | `#0E7A78` | `#3ECFC9` |

Regeln:

- Jede Linie auf der Karte erhält ein Casing (1–2 px Kontur in Gegenfarbe),
  damit sie auf jedem Kartenuntergrund sichtbar bleibt.
- Farbe ist nie der einzige Informationsträger. Immer zusätzlich Piktogramm und
  Kürzel (z.B. "IC 723").
- Fusswege: grau gestrichelt, keine eigene Kategorie.
- Schiff und Seilbahn bilden eine eigene, fünfte Kategorie (siehe Tabelle oben).

---

## 4. Seiten und Elemente

### 4.1 Suche

- Felder: Von, Bis, Via (Via ausklappbar). Tauschen-Button für Von/Bis.
- Autocomplete über die Haltestellensuche, sortiert nach Distanz.
- Haltestellen können mit `*` als Favorit markiert werden. Favoriten erscheinen
  oben in der Suche. Nur Haltestellen, keine Relationen.
- Zeitwahl mit Ab/An-Umschalter und "Jetzt"-Kurzwahl.
- Filter-Chips nach den vier Farbkategorien.
- Umsteige-Tempo direkt erreichbar, pro Suche überschreibbar.

### 4.2 Verbindungsliste

Darstellung angelehnt an die SBB-App:

- Ein Strich mit Punkten für die Umstiege, in den Kategorienfarben.
- Unten: Gesamtfahrzeit und erster Zug mit dessen Endstation.
- Verspätung inline: Sollzeit durchgestrichen, Istzeit daneben.
- Abfahrtsgleis in der Zeile.
- Anschluss-Ampel bereits in der Liste.
- Scrollen nach oben/unten lädt frühere/spätere Verbindungen.

### 4.3 Verbindungsdetail

- Aufklappbar, zeigt alle Umstiege mit Gleis und Zeiten.
- Zugnummer sichtbar.
- Wagenreihung jeweils unten, inklusive Zugbezeichnung. Datenquelle ist die
  jeweilige Formations-API, **nicht** hardcodierte Kompositionen.
- Ist für ein Land keine Wagenreihung verfügbar, wird nichts angezeigt. Keine
  geschätzten Sektorangaben.
- Von hier aus wird eine Fahrt als "aktive Fahrt" gespeichert.

### 4.4 Aktive Fahrt

- Wird aus dem Verbindungsdetail heraus gestartet.
- Anzeige als Live-Widget:
  - iOS: Live Activity (ActivityKit), Aktualisierung über APNs-Push.
  - Android: Live Updates (Android 16, `ProgressStyle`), Foreground Service.
    Fallback auf Ongoing Notification bei älteren Versionen.
- Inhalt: Zug, Endbahnhof, nächster Halt, Gleis, Sektor, Anschluss-Ampel.
- Zusätzlich Home-Screen-Widget mit Zug und Endbahnhof.
- Es kann immer nur **eine** aktive Fahrt gleichzeitig geben.
- Läuft keine aktive Fahrt, verschwinden Live-Widget und Home-Screen-Widget
  vollständig. Kein Platzhalter, kein Ersatzinhalt.
- **Keine Umplanungslogik.** Eine Verbindung kann gelöscht und eine neue
  hinzugefügt werden. Mehr nicht.
- Ausstiegs-Alarm: Benachrichtigung mit Vibration kurz vor dem Zielbahnhof,
  geofence-/shape-basiert.
- Kein automatisches Tracking. Fahrten werden ausschliesslich manuell erfasst.

### 4.5 Karte

- Datumsauswahl oben. Es wird immer genau ein Tag angezeigt, keine Zeiträume.
- Darstellung der an diesem Tag gefahrenen Strecken.
- Zuglinien folgen dem Gleisverlauf, Buslinien dem Strassenverlauf.
  Vorgehen: vorhandene GTFS-Shapes verwenden, wo diese fehlen oder zu grob sind,
  gegen OSM-Geometrie (`railway=rail` bzw. Strassennetz) snappen.
- Das Matching wird einmalig beim Abschluss einer Fahrt berechnet und die
  fertige Polyline gespeichert. Nicht bei jedem Kartenaufruf neu.
- Die Karte ist gleichzeitig das Fahrtenlog. Keine separate Log-Seite.

### 4.6 Statistik

Zeitraum-Umschalter: Tag, Woche, Monat, Jahr. Die Woche beginnt am Montag.

Layout: eine grosse Gesamtkennzahl oben, darunter ein Raster aus Kacheln mit den
Detailwerten (Bento-Grid, angelehnt an Apple-Produktübersichten).

Kennzahlen:

- Gefahrene Kilometer (aus der gematchten Geometrie, nicht Luftlinie).
  Fusswege beim Umsteigen zählen nicht mit.
- Durchschnittsgeschwindigkeit, berechnet über die **reine Fahrzeit**
  (ohne Umsteigewartezeit).
- Anzahl Züge und Busse.
- Kumulierte Realverspätung.

Aufschlüsselung zusätzlich nach den vier Farbkategorien.

Es zählen ausschliesslich geloggte Fahrten.

### 4.7 Fahrt nachtragen

- Verbindungen können nachträglich als gefahren markiert werden.
- Zeitlimit: maximal bis zum Vortag. Nichts, was länger zurückliegt.
- Nachgetragene Fahrten haben keine Echtzeitdaten. Sie werden mit dem Flag
  `hasRealtimeData = false` gespeichert.
- Sie zählen bei Kilometern, Fahrzeit und Anzahl Fahrten voll mit, werden aber
  aus der Verspätungsstatistik ausgeschlossen.

### 4.8 Einstellungen

- Umsteige-Tempo: drei Stufen. Die Werte sind Zuschläge auf die offizielle
  Mindestumsteigezeit des jeweiligen Bahnhofs, keine absoluten Werte.

  | Stufe | Zuschlag |
  |---|---|
  | Langsam | +5 min |
  | Normal | +2 min |
  | Schnell | ±0 min |

  Die Einstellung wirkt sowohl auf die Suchergebnisse als auch auf die
  Anschluss-Ampel der aktiven Fahrt.

- Sprache: Deutsch / Englisch.
- Datenexport als CSV. Zielort wählt der Nutzer über den Systemdialog
  (Storage Access Framework auf Android, Files-Picker auf iOS). Damit sind
  Google Drive und iCloud Drive gleichermassen als Ziel möglich.
- Ein plattformspezifisches Auto-Backup ist optional und wird erst nach dem
  manuellen Export umgesetzt.

---

## 5. Datenmodell (Grundstruktur)

Eine Reise wird als eigenes Objekt mit eingefrorenem Ursprungsplan gespeichert.
Das ist Voraussetzung für die Berechnung der Realverspätung.

```
Journey
  id
  baselineArrival        Soll-Ankunft der ursprünglich gewählten Verbindung
  baselineLegs[]         eingefroren, wird nie überschrieben
  actualLegs[]           tatsächlich gefahrene Abschnitte
  actualArrival
  hasRealtimeData        false bei nachgetragenen Fahrten
  matchedPolyline        Ergebnis des Map-Matchings
```

Pro Abschnitt werden vier Rohwerte gespeichert, sekundengenau:
Soll-Abfahrt, Ist-Abfahrt, Soll-Ankunft, Ist-Ankunft. Verspätungen werden nicht
vorberechnet gespeichert, sondern jederzeit aus den Rohwerten abgeleitet.

---

## 6. Verspätungsberechnung

**Leitmetrik ist immer die Realverspätung**, also der tatsächliche Zeitverlust:

```
Realverspätung = actualArrival − baselineArrival
```

Regeln:

- Frühankünfte werden **nicht** bei 0 gekappt. Sie werden als eigene
  Negativ-Statistik ausgewiesen (Gutschrift).
- Sekundengenau speichern, erst in der Anzeige runden.
- Ausfälle werden als eigene Kategorie erfasst, nicht als normale Verspätung.
- Zusätzlich wird eine Vergleichszählung nach offizieller Definition geführt
  (alles unter 3 Minuten gilt als pünktlich), um beide Werte gegenüberstellen
  zu können.
- Freiwillige Unterbrechungen verfälschen die Statistik nicht. Ableitung:
  - Ist-Ankunft am Umsteigebahnhof nach Soll-Abfahrt des Anschlusses
    → erzwungen, zählt.
  - Anschluss war erreichbar, wurde aber nicht genutzt
    → freiwillig, als Unterbruch markiert und aus der Bilanz gerechnet.
  - Grenzfälle entscheidet die eingestellte Umsteige-Tempo-Stufe.

---

## 7. Foldable-Anpassung

- Aufgeklappt: zweispaltig, links Verbindungsliste, rechts Detail bzw. Karte.
- Tabletop-Modus (halb aufgeklappt): obere Hälfte zeigt gross den nächsten Halt
  mit Gleis und Sektor, untere Hälfte die Bedienelemente.
- Cover-Screen: reduzierte Variante des Home-Screen-Widgets.
- Statistik aufgeklappt: dreispaltiges Kachelraster, Hero-Kachel über volle Breite.

---

## 8. Reihenfolge der Umsetzung

Vorschlag, Freigabe durch den Projektinhaber erforderlich:

1. Projektgerüst, Persistenz, Anbindung Transitous.
2. Suche, Verbindungsliste, Verbindungsdetail.
3. Aktive Fahrt ohne Widget (reine In-App-Ansicht).
4. **Früher Wegwerf-Prototyp für Live Activity (iOS) und Live Update (Android).**
   Ziel: nachweisen, dass der Platform Channel funktioniert und Daten ankommen.
   Bewusst früh, weil ein Scheitern hier die Architektur der aktiven Fahrt
   betrifft. Ebenso einmalig durchspielen: App Groups für das iOS-Widget.
5. Fahrtenlog, Map-Matching, Karte.
6. Statistik.
7. Wagenreihung und Auslastung (Anreicherungs-Layer).
8. Ausstiegs-Alarm.
9. CSV-Export.
10. Foldable-Layouts.
11. iOS-Feinschliff und Test auf Gerät.

Entwicklung und Test primär auf Android. iOS-Gerät steht zum Testen zur
Verfügung, wird aber gegen Ende einbezogen.

---

## 9. Offene Punkte

Diese Punkte sind **nicht entschieden**. Sie werden vor der Umsetzung der
betroffenen Bereiche geklärt. Der Assistent entscheidet sie nicht selbst.

- [x] Farbliche Behandlung von Schiff und Seilbahn — eigene 5. Kategorie, siehe Abschnitt 3
- [ ] Umfang und Spaltenaufbau des CSV-Exports
- [ ] Kartenstil: MOTIS-Vektortiles oder eigener MapLibre-Style
- [ ] Lizenz / Veröffentlichung des Quellcodes

---

## 10. Bekannte Einschränkungen der Datenquellen

Diese sind Rahmenbedingungen, keine Fehler. Sie werden nicht umgangen.

- **Formationsdaten CH:** nur für heute bis +3 Tage abfragbar, keine
  Vergangenheit. Nur für Verkehrsunternehmen, die ihre Daten freigegeben haben.
  Für ein Archiv muss die Formation während der Fahrt gespeichert werden.
- **Wagenreihung DE:** am Zielbahnhof eines Zuges nicht abfragbar. Abfrage nur
  für Abfahrten von jetzt bis etwa zwei Stunden in die Zukunft.
- **Echtzeitdaten:** grundsätzlich flüchtig, für die Vergangenheit nicht
  rekonstruierbar.
- **Android-Hintergrundausführung:** OxygenOS beendet Hintergrundprozesse
  aggressiv. Die App muss manuell von der Akku-Optimierung ausgenommen werden.
- **MOTIS-Selfhosting** ist keine Option; der Import von Gesamteuropa sprengt
  übliche Hardware. Es wird die öffentliche Instanz genutzt.
