SELECT COUNT (*) AS total_matches
FROM raw_matches;

SELECT league, COUNT (*) as match_count
FROM raw_matches
GROUP BY league;

SELECT COUNT (*) AS missing_dates
FROM raw_matches
WHERE match_date IS NULL;

SELECT full_time_result, COUNT (*)
FROM raw_matches
GROUP BY full_time_result;

SELECT league, AVG(home_goals + away_goals) AS avg_goals_per_match
FROM raw_matches
GROUP BY league;
