import pandas as pd
from pathlib import Path

# Ordnerpfade
RAW_DIR = Path("data/raw")
OUT_DIR = Path("data/processed")
OUT_DIR.mkdir(parents=True, exist_ok=True)

# Rohdateien und zugehörige Ligen
files = [
    ("premier_league_2024_2025.csv", "Premier League"),
    ("bundesliga_2024_2025.csv", "Bundesliga"),
    ("la_liga_2024_2025.csv", "La Liga"),
    ("serie_a_2024_2025.csv", "Serie A"),
    ("ligue_1_2024_2025.csv", "Ligue 1"),
]

# Spalten aus den football-data.co.uk CSV-Dateien
source_columns = [
    "Div", "Date", "Time",
    "HomeTeam", "AwayTeam",
    "FTHG", "FTAG", "FTR",
    "HTHG", "HTAG", "HTR",
    "HS", "AS", "HST", "AST",
    "HF", "AF", "HC", "AC",
    "HY", "AY", "HR", "AR"
]

# Umbenennung auf saubere Spaltennamen
rename_columns = {
    "Div": "division",
    "Date": "match_date",
    "Time": "match_time",
    "HomeTeam": "home_team",
    "AwayTeam": "away_team",
    "FTHG": "home_goals",
    "FTAG": "away_goals",
    "FTR": "full_time_result",
    "HTHG": "half_time_home_goals",
    "HTAG": "half_time_away_goals",
    "HTR": "half_time_result",
    "HS": "home_shots",
    "AS": "away_shots",
    "HST": "home_shots_on_target",
    "AST": "away_shots_on_target",
    "HF": "home_fouls",
    "AF": "away_fouls",
    "HC": "home_corners",
    "AC": "away_corners",
    "HY": "home_yellow_cards",
    "AY": "away_yellow_cards",
    "HR": "home_red_cards",
    "AR": "away_red_cards"
}

# Finale Reihenfolge der Spalten für PostgreSQL-Import
output_columns = [
    "division",
    "match_date",
    "match_time",
    "home_team",
    "away_team",
    "home_goals",
    "away_goals",
    "full_time_result",
    "half_time_home_goals",
    "half_time_away_goals",
    "half_time_result",
    "home_shots",
    "away_shots",
    "home_shots_on_target",
    "away_shots_on_target",
    "home_fouls",
    "away_fouls",
    "home_corners",
    "away_corners",
    "home_yellow_cards",
    "away_yellow_cards",
    "home_red_cards",
    "away_red_cards",
    "league",
    "season"
]

# Spalten, die logisch ganze Zahlen sein müssen
integer_columns = [
    "home_goals",
    "away_goals",
    "half_time_home_goals",
    "half_time_away_goals",
    "home_shots",
    "away_shots",
    "home_shots_on_target",
    "away_shots_on_target",
    "home_fouls",
    "away_fouls",
    "home_corners",
    "away_corners",
    "home_yellow_cards",
    "away_yellow_cards",
    "home_red_cards",
    "away_red_cards"
]

all_matches = []

for filename, league in files:
    path = RAW_DIR / filename

    if not path.exists():
        raise FileNotFoundError(f"Datei nicht gefunden: {path}")

    df = pd.read_csv(path)

    # Nur Spalten verwenden, die tatsächlich existieren
    existing_columns = [col for col in source_columns if col in df.columns]
    df = df[existing_columns].copy()

    # Spalten umbenennen
    df = df.rename(columns=rename_columns)

    # Zusatzspalten ergänzen
    df["league"] = league
    df["season"] = "2024/2025"

    # Fehlende Spalten ergänzen, damit alle Dateien gleiche Struktur haben
    for col in output_columns:
        if col not in df.columns:
            df[col] = pd.NA

    # Nur finale Spalten in richtiger Reihenfolge behalten
    df = df[output_columns]

    all_matches.append(df)

# Alle Ligen zusammenführen
matches = pd.concat(all_matches, ignore_index=True)

# Datum sauber in ISO-Format umwandeln: YYYY-MM-DD
matches["match_date"] = pd.to_datetime(
    matches["match_date"],
    dayfirst=True,
    errors="coerce"
).dt.date

# Uhrzeit sauber umwandeln
matches["match_time"] = pd.to_datetime(
    matches["match_time"],
    format="%H:%M",
    errors="coerce"
).dt.time

# Zahlen-Spalten sauber in Integer umwandeln
# Dadurch wird aus 0.0 sauber 0
for col in integer_columns:
    matches[col] = pd.to_numeric(matches[col], errors="coerce").astype("Int64")

# Exportpfad
output_path = OUT_DIR / "matches_2024_2025.csv"

# CSV für PostgreSQL speichern
matches.to_csv(output_path, index=False)

print(f"Saved {len(matches)} rows to {output_path}")
print()
print("Rows per league:")
print(matches["league"].value_counts())
print()
print("Preview:")
print(matches.head())
