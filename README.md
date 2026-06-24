# Football Performance SQL Analysis

Dieses Projekt analysiert Fussballspieldaten der Saison 2024/2025 aus fünf grossen europäischen Ligen mit PostgreSQL.

Ziel des Projekts ist es, ein sauberes SQL-Portfolio-Projekt aufzubauen. Dabei werden Rohdaten mit Python vorbereitet, in PostgreSQL importiert, in normalisierte Tabellen überführt und anschliessend mit SQL analysiert.

## Projektüberblick

Analysiert werden Spieldaten aus folgenden Ligen:

- Premier League
- Bundesliga
- La Liga
- Serie A
- Ligue 1

Die ursprünglichen CSV-Dateien werden zuerst mit Python bereinigt. Danach werden die Daten in PostgreSQL importiert und in eine relationale Datenbankstruktur aufgeteilt.

## Verwendete Technologien

- PostgreSQL
- SQL
- Python
- pandas
- Git
- Linux Terminal

## Projektstruktur

```text
football-performance-sql-analysis/
├── data/
│   ├── raw/
│   └── processed/
├── scripts/
│   └── prepare_data.py
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_import_data.sql
│   ├── 03_data_quality_checks.sql
│   ├── 04_create_normalized_tables.sql
│   └── 05_analysis_queries.sql
├── README.md
└── requirements.txt
```

## Datenworkflow

```text
Rohdaten als CSV
→ Datenbereinigung mit Python
→ bereinigte CSV-Datei
→ Import in PostgreSQL
→ Staging-Tabelle raw_matches
→ normalisierte Tabellen
→ Analyse-Queries mit SQL
```

## Datenbankmodell

Die finale Datenbank besteht aus mehreren relationalen Tabellen:

- `raw_matches`: Staging-Tabelle für die importierten CSV-Daten
- `leagues`: eindeutige Ligen
- `teams`: eindeutige Teams mit Bezug zur jeweiligen Liga
- `matches`: Grunddaten zu jedem Spiel, z. B. Datum, Teams und Tore
- `match_stats`: Detailstatistiken zu Spielen, z. B. Schüsse, Fouls, Ecken und Karten

Durch diese Struktur können die Daten mit Joins, Aggregationen und Bedingungen sauber analysiert werden.

## Wichtige SQL-Konzepte

In diesem Projekt werden unter anderem folgende SQL-Konzepte verwendet:

- `JOIN`
- `GROUP BY`
- `ORDER BY`
- `CASE WHEN`
- `UNION ALL`
- `COUNT`
- `SUM`
- `AVG`
- Primary Keys
- Foreign Keys
- Normalisierung
- Staging-Tabelle
- Analyse-Queries

## Analysefragen

Die Datei `05_analysis_queries.sql` enthält sechs zentrale SQL-Analysen:

1. Anzahl Spiele pro Liga
2. Durchschnittliche Tore pro Spiel pro Liga
3. Mannschaften mit den meisten Toren
4. Schusseffizienz pro Team
5. Heimvorteil pro Liga
6. Berechnete Ligatabelle

Diese Abfragen bilden die Grundlage für weitere Analysen zu Teamleistung, Ligavergleich, Effizienz und Heimvorteil.

## Beispiel: Ligatabelle

Eine zentrale Analyse ist die Berechnung einer Ligatabelle direkt mit SQL.

Dabei werden Punkte anhand der Tore berechnet:

- Sieg: 3 Punkte
- Unentschieden: 1 Punkt
- Niederlage: 0 Punkte

Da Heim- und Auswärtsteams in unterschiedlichen Spalten gespeichert sind, wird `UNION ALL` verwendet, um beide Perspektiven in eine gemeinsame Team-Sicht zu bringen.

Dadurch können anschliessend pro Team folgende Werte berechnet werden:

- Spiele
- Punkte
- erzielte Tore
- Gegentore
- Tordifferenz

## Beispiel: Schusseffizienz

Für die Schusseffizienz werden Tore aus der Tabelle `matches` und Schüsse aus der Tabelle `match_stats` kombiniert.

Die Berechnung zeigt, welche Teams ihre Abschlüsse besonders effizient in Tore umwandeln.

```text
Schusseffizienz = Tore / Schüsse
```

Auch hier wird `UNION ALL` verwendet, damit Heim- und Auswärtswerte gemeinsam pro Team analysiert werden können.


## Beispielergebnisse

Die folgenden Tabellen zeigen ausgewählte Resultate aus den SQL-Abfragen. Die vollständigen Queries befinden sich in `sql/05_analysis_queries.sql`.

### 1. Anzahl Spiele pro Liga

| Liga | Anzahl Spiele |
|---|---:|
| La Liga | 380 |
| Serie A | 380 |
| Premier League | 380 |
| Bundesliga | 306 |
| Ligue 1 | 306 |

### 2. Durchschnittliche Tore pro Spiel pro Liga

| Liga | Durchschnittliche Tore |
|---|---:|
| Bundesliga | 3.13 |
| Ligue 1 | 2.98 |
| Premier League | 2.93 |
| La Liga | 2.62 |
| Serie A | 2.56 |

### 3. Mannschaften mit den meisten Toren Top 5

| Rang | Team | Tore |
|---:|---|---:|
| 1 | Barcelona | 102 |
| 2 | Bayern Munich | 99 |
| 3 | Paris SG | 92 |
| 4 | Liverpool | 86 |
| 5 | Inter | 79 |

### 4. Schusseffizienz pro Team Top 5

| Rang | Team | Tore | Schüsse | Schusseffizienz |
|---:|---|---:|---:|---:|
| 1 | Strasbourg | 56 | 353 | 15.86% |
| 2 | Marseille | 74 | 476 | 15.55% |
| 3 | Bayern Munich | 99 | 640 | 15.47% |
| 4 | Barcelona | 102 | 678 | 15.04% |
| 5 | Brentford | 66 | 441 | 14.97% |

### 5. Heimvorteil pro Liga

| Liga | Heimsiege | Unentschieden | Auswärtssiege |
|---|---:|---:|---:|
| Bundesliga | 118 | 77 | 111 |
| La Liga | 169 | 97 | 114 |
| Ligue 1 | 143 | 62 | 101 |
| Premier League | 155 | 93 | 132 |
| Serie A | 151 | 108 | 121 |

### 6. Beispiel: Bundesliga-Tabelle Top 5

| Rang | Team | Spiele | Punkte | Tore | Gegentore | Tordifferenz |
|---:|---|---:|---:|---:|---:|---:|
| 1 | Bayern Munich | 34 | 82 | 99 | 32 | 67 |
| 2 | Leverkusen | 34 | 69 | 72 | 43 | 29 |
| 3 | Ein Frankfurt | 34 | 60 | 68 | 46 | 22 |
| 4 | Dortmund | 34 | 57 | 71 | 51 | 20 |
| 5 | Freiburg | 34 | 55 | 49 | 53 | -4 |


## Projekt ausführen

1. Virtuelle Umgebung erstellen:

```bash
python -m venv .venv
```

2. Virtuelle Umgebung aktivieren:

```bash
source .venv/bin/activate
```

3. Abhängigkeiten installieren:

```bash
pip install -r requirements.txt
```

4. Daten vorbereiten:

```bash
python scripts/prepare_data.py
```

5. PostgreSQL-Datenbank erstellen:

```bash
createdb football_sql
```

6. SQL-Dateien in der richtigen Reihenfolge ausführen:

```bash
psql -d football_sql -f sql/01_create_tables.sql
psql -d football_sql -f sql/02_import_data.sql
psql -d football_sql -f sql/03_data_quality_checks.sql
psql -d football_sql -f sql/04_create_normalized_tables.sql
psql -d football_sql -f sql/05_analysis_queries.sql
```

## Ziel des Projekts

Dieses Projekt wurde als praktisches SQL-Portfolio-Projekt erstellt.

Es zeigt:

- Datenbereinigung mit Python
- Import von CSV-Daten in PostgreSQL
- Aufbau einer relationalen Datenbank
- Normalisierung von Rohdaten
- Verwendung von Primary Keys und Foreign Keys
- Analyse mit Joins, Aggregationen und Bedingungen
- Übersetzung fachlicher Fussballlogik in SQL

## Fazit

Das Projekt zeigt, wie aus mehreren Rohdatenquellen eine strukturierte relationale Datenbank aufgebaut werden kann.

Mit SQL werden daraus aussagekräftige Analysen zu Ligen, Teams, Toren, Schüssen und Tabellenständen erstellt.
