DROP TABLE IF EXISTS leagues;

CREATE TABLE leagues (
	league_id SERIAL PRIMARY KEY,
	league_name TEXT NOT NULL UNIQUE
);

INSERT INTO leagues (league_name)
SELECT DISTINCT league
FROM raw_matches
ORDER BY league;

SELECT *
FROM leagues;

DROP TABLE IF EXISTS teams;

CREATE TABLE teams(
	team_id SERIAL PRIMARY KEY,
	team_name TEXT NOT NULL UNIQUE,
	league_id INT NOT NULL,
	CONSTRAINT fk_teams_leagues
		FOREIGN KEY (league_id)
		REFERENCES leagues(league_id),
	CONSTRAINT teams_team_league_unique
		UNIQUE (team_name, league_id)
);

INSERT INTO teams (team_name, league_id)
SELECT DISTINCT
	team_data.team_name,
	l.league_id
FROM (
	SELECT home_team AS team_name, league
	FROM raw_matches

	UNION

	SELECT away_team AS team_name, league
	FROM raw_matches
) AS team_data
JOIN leagues l 
	ON team_data.league = l.league_name
ORDER BY l.league_id, team_data.team_name;

SELECT * FROM teams
ORDER BY league_id, team_name;

DROP TABLE IF EXISTS matches;

CREATE TABLE matches(
	match_id SERIAL PRIMARY KEY,
	league_id INT NOT NULL,
	match_date DATE NOT NULL,
	match_time TIME,
	home_team_id INT NOT NULL,
	away_team_id INT NOT NULL,
	home_goals INT NOT NULL,
	away_goals INT NOT NULL,

	CONSTRAINT fk_matches_keagues
		FOREIGN KEY (league_id)
		REFERENCES leagues(league_id),
	
	CONSTRAINT fk_home_teams
		FOREIGN KEY (home_team_id)
		REFERENCES teams(team_id),

	CONSTRAINT fk_away_team 
		FOREIGN KEY (away_team_id)
		REFERENCES teams(team_id)
);

INSERT INTO matches (
	league_id,
	 match_date,
	 match_time, 
	 home_team_id,
	 away_team_id,
	 home_goals,
	 away_goals)
SELECT
	l.league_id,
	r.match_date,
	r.match_time,
	ht.team_id AS home_team_id,
	at.team_id AS away_team_id,
	r.home_goals,
	r.away_goals
	
FROM raw_matches r
JOIN leagues l 
	ON r.league = l.league_name
JOIN teams ht
	ON r.home_team = ht.team_name
	AND l.league_id = ht.league_id
JOIN teams at
	ON r.away_team = at.team_name
	AND l.league_id = at.league_id;


DROP TABLE IF EXISTS match_stats;

CREATE TABLE match_stats (
    match_stat_id SERIAL PRIMARY KEY,
    match_id INT NOT NULL UNIQUE,
    half_time_home_goals INT,
    half_time_away_goals INT,
    half_time_result TEXT,
    home_shots INT,
    away_shots INT,
    home_shots_on_target INT,
    away_shots_on_target INT,
    home_fouls INT,
    away_fouls INT,
    home_corners INT,
    away_corners INT,
    home_yellow_cards INT,
    away_yellow_cards INT,
    home_red_cards INT,
    away_red_cards INT,

    CONSTRAINT fk_match_stats_matches
        FOREIGN KEY (match_id)
        REFERENCES matches(match_id)
);

INSERT INTO match_stats (
    match_id,
    half_time_home_goals,
    half_time_away_goals,
    half_time_result,
    home_shots,
    away_shots,
    home_shots_on_target,
    away_shots_on_target,
    home_fouls,
    away_fouls,
    home_corners,
    away_corners,
    home_yellow_cards,
    away_yellow_cards,
    home_red_cards,
    away_red_cards
)
SELECT
    m.match_id,
    r.half_time_home_goals,
    r.half_time_away_goals,
    r.half_time_result,
    r.home_shots,
    r.away_shots,
    r.home_shots_on_target,
    r.away_shots_on_target,
    r.home_fouls,
    r.away_fouls,
    r.home_corners,
    r.away_corners,
    r.home_yellow_cards,
    r.away_yellow_cards,
    r.home_red_cards,
    r.away_red_cards
FROM raw_matches r
JOIN leagues l
    ON r.league = l.league_name
JOIN teams ht
    ON r.home_team = ht.team_name
    AND l.league_id = ht.league_id
JOIN teams at
    ON r.away_team = at.team_name
    AND l.league_id = at.league_id
JOIN matches m
    ON m.league_id = l.league_id
    AND m.home_team_id = ht.team_id
    AND m.away_team_id = at.team_id
    AND m.match_date = r.match_date;
