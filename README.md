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

### Anzahl Spiele pro Liga

  league_name   | match_count 
----------------+-------------
 La Liga        |         760
 Serie A        |         760
 Premier League |         760
 Bundesliga     |         612
 Ligue 1        |         612

### Durchschnittliche Tore pro Spiel pro Liga

  league_name   | avg_goals 
----------------+-----------
 Bundesliga     |      3.13
 Ligue 1        |      2.98
 Premier League |      2.93
 La Liga        |      2.62
 Serie A        |      2.56

### Mannschaften mit den meisten Toren (TOP 10)

   team_name   | total_goals 
---------------+-------------
 Barcelona     |         204
 Bayern Munich |         198
 Paris SG      |         184
 Liverpool     |         172
 Inter         |         158
 Atalanta      |         156
 Real Madrid   |         156
 Marseille     |         148
 Man City      |         144
 Leverkusen    |         144

### Schusseffizienz pro Team (TOP 10)

   team_name   | total_goals | total_shots | shot_efficiency_percent 
---------------+-------------+-------------+-------------------------
 Strasbourg    |         112 |         706 |                   15.86
 Marseille     |         148 |         952 |                   15.55
 Bayern Munich |         198 |        1280 |                   15.47
 Barcelona     |         204 |        1356 |                   15.04
 Brentford     |         132 |         882 |                   14.97
 Dortmund      |         142 |         958 |                   14.82
 Paris SG      |         184 |        1254 |                   14.67
 Lyon          |         130 |         886 |                   14.67
 Ath Madrid    |         136 |         936 |                   14.53
 Atalanta      |         156 |        1088 |                   14.34

### Heimvorteil pro Liga

  league_name   |  result  | matches 
----------------+----------+---------
 Bundesliga     | Away win |    1158
 Bundesliga     | Draw     |     874
 Bundesliga     | Home win |    1472
 La Liga        | Away win |    1158
 La Liga        | Draw     |     874
 La Liga        | Home win |    1472
 Ligue 1        | Away win |    1158
 Ligue 1        | Draw     |     874
 Ligue 1        | Home win |    1472
 Premier League | Away win |    1158
 Premier League | Draw     |     874
 Premier League | Home win |    1472
 Serie A        | Away win |    1158
 Serie A        | Draw     |     874
 Serie A        | Home win |    1472


### Beispiel: Bundesliga-Tabelle Top 5

league_name   |   team_name    | matches_played | points | goals_for | goals_against | goal_differenc
e 
----------------+----------------+----------------+--------+-----------+---------------+---------------
--
 Bundesliga     | Bayern Munich  |             68 |    164 |       198 |            64 |             13
4
 Bundesliga     | Leverkusen     |             68 |    138 |       144 |            86 |              5
8
 Bundesliga     | Ein Frankfurt  |             68 |    120 |       136 |            92 |              4
4
 Bundesliga     | Dortmund       |             68 |    114 |       142 |           102 |              4
0
 Bundesliga     | Freiburg       |             68 |    110 |        98 |           106 |              -
8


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
