SELECT first_name, last_name, height AS player_height
FROM players
WHERE height > 75
ORDER BY height DESC;
