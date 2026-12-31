SELECT players.first_name, players.last_name
FROM players
JOIN salaries
ON players.id = salaries.player_id
JOIN performances
ON salaries.player_id = performances.player_id
AND salaries.year = performances.year
WHERE salaries.year = 2001
AND players.id IN (
    SELECT performances.player_id
    FROM performances
    JOIN salaries
    ON performances.player_id = salaries.player_id
    AND performances.year = salaries.year
    WHERE performances.year = 2001
    AND performances.H > 0
    ORDER BY 1.0 * salaries.salary / performances.H ASC
    LIMIT 10
)
AND players.id IN (
    SELECT performances.player_id
    FROM performances
    JOIN salaries
    ON performances.player_id = salaries.player_id
    AND performances.year = salaries.year
    WHERE performances.year = 2001
    AND performances.RBI > 0
    ORDER BY 1.0 * salaries.salary / performances.RBI ASC
    LIMIT 10
)
ORDER BY players.id ASC;
