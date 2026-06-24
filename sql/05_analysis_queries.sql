-- 1. Anzahl Spiele pro Liga 

SELECT 
	l.league_name, 
	COUNT (*) AS match_count
FROM matches m
JOIN leagues l
	ON m.league_id = l.league_id
GROUP BY l.league_name
ORDER BY match_count DESC;


--2. Durchschnittliche Tore pro Spiel pro Liga

SELECT 
	l.league_name, 
	ROUND(AVG((m.home_goals + m.away_goals)::numeric), 2) AS avg_goals
FROM matches m
JOIN leagues l 
ON m.league_id = l.league_id
GROUP BY l.league_name
ORDER BY avg_goals DESC;


--3. Mannschaften mit den meisten Toren

SELECT
	t.team_name,
	SUM(team_goals.goals) AS total_goals
FROM (
    	SELECT
        	home_team_id AS team_id,
        	home_goals AS goals
    	FROM matches

    	UNION ALL

    	SELECT
        	away_team_id AS team_id,
        	away_goals AS goals
    	FROM matches
) 	AS team_goals
JOIN teams t
    ON team_goals.team_id = t.team_id
GROUP BY t.team_name
ORDER BY total_goals DESC
LIMIT 10;


--4. Schusseffizienz pro Team

SELECT
	t.team_name,
	SUM(goals) AS total_goals,
	SUM(shots) AS total_shots,
	ROUND(SUM(goals)::numeric / NULLIF(SUM(shots), 0) * 100, 2) AS shot_efficiency_percent
FROM (
	SELECT
		m.home_team_id AS team_id,
		m.home_goals AS goals,
		ms.home_shots AS shots
	FROM matches m
	JOIN match_stats ms
		ON m.match_id = ms.match_id

	UNION ALL

	SELECT
		m.away_team_id AS team_id,
		m.away_goals AS goals,
		ms.away_shots AS shots
	FROM matches m
	JOIN match_stats ms
		ON m.match_id = ms.match_id
) AS team_shots
JOIN teams t
	ON t.team_id = team_shots.team_id


GROUP BY team_name
ORDER BY shot_efficiency_percent DESC
LIMIT 10;

		
--5. Heimvorteil

SELECT 
	l.league_name,
	CASE
		WHEN m.home_goals > m.away_goals THEN 'Home win'
		WHEN m.home_goals = m.away_goals THEN 'Draw'
		ELSE 'Away win'
	END AS result,
	COUNT (*) AS matches
FROM matches m
JOIN leagues l 
	ON m.league_id = m.league_id

GROUP BY 
	l.league_name,
	result
ORDER BY 
	l.league_name,
	result;


--6. Ligatabellen

SELECT
    l.league_name,
    t.team_name,
    COUNT(*) AS matches_played,
    SUM(points) AS points,
    SUM(goals_for) AS goals_for,
    SUM(goals_against) AS goals_against,
    SUM(goals_for - goals_against) AS goal_difference
FROM(
	SELECT
		league_id,
		home_team_id AS team_id,
		home_goals AS goals_for,
		away_goals AS goals_against,				
		CASE
			WHEN home_goals > away_goals THEN 3
			WHEN home_goals = away_goals THEN 1
			ELSE 0
		END AS points
	FROM matches

	UNION ALL

	SELECT
		league_id,
		away_team_id AS team_id,
		away_goals AS goals_for,
		home_goals AS goals_against,
		CASE
			WHEN away_goals > home_goals THEN 3
			WHEN away_goals = home_goals THEN 1
			ELSE 0
		END AS points
	FROM matches
) AS team_results

JOIN leagues l 
	ON l.league_id = team_results.league_id

JOIN teams t
	ON t.team_id = team_results.team_id

GROUP BY
	l.league_name, 
	team_name
ORDER BY
	l.league_name, points DESC, goal_difference DESC, goals_for DESC;
