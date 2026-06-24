SET datestyle = 'ISO, DMY';

TRUNCATE TABLE matches;

\copy matches (division, match_date, match_time, home_team, away_team, home_goals, away_goals, full_time_result, half_time_home_goals, half_time_away_goals, half_time_result, home_shots, away_shots, home_shots_on_target, away_shots_on_target, home_fouls, away_fouls, home_corners, away_corners, home_yellow_cards, away_yellow_cards, home_red_cards, away_red_cards, league, season) FROM '/home/victor/Projects/football-performance-sql-analysis/data/processed/matches_2024_2025.csv' DELIMITER ',' CSV HEADER
