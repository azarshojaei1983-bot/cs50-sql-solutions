SELECT teams.name, SUM(performances.H) AS "total hits"
FROM teams
JOIN salaries
ON teams.id = salaries.team_id
JOIN performances
ON salaries.player_id = performances.player_id
AND salaries.year = performances.year
WHERE performances.year = 2001
GROUP BY teams.id
ORDER BY "total hits" DESC
LIMIT 5;
