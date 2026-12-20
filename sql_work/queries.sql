-- Stints per player
SELECT player_name, COUNT(*) AS stints
FROM injuries
GROUP BY player_name ORDER BY stints DESC;

-- Pitchers by throwing hand: players, stints, stints per pitcher
SELECT hand, COUNT(DISTINCT(injuries.player_name)) AS pitcher_count, COUNT(*) AS stints, ROUND(COUNT(*) * 1.0 / COUNT(DISTINCT injuries.player_name), 1) AS pitcherstints
FROM injuries
INNER JOIN pitchers
    ON injuries.player_name = pitchers.player_name
GROUP BY hand;

-- Total days on the IL per player
-- (includes offseason days when activation came after the season)
SELECT player_name,
       COUNT(*) AS stints,
       SUM(julianday(return_date) - julianday(start_date) ) AS days_out
FROM injuries
GROUP BY player_name
ORDER BY days_out DESC;

-- Pitchers: stints and days out (Ohtani counted in both groups)
SELECT COUNT(DISTINCT i.player_name) AS players,
       COUNT(*) AS stints,
       SUM(julianday(i.return_date) - julianday(i.start_date)) AS days_out
FROM injuries i
JOIN pitchers p ON i.player_name = p.player_name;

-- Hitters: stints and days out (Ohtani counted in both groups)
SELECT COUNT(DISTINCT i.player_name) AS players,
       COUNT(*) AS stints,
       SUM(julianday(i.return_date) - julianday(i.start_date)) AS days_out
FROM injuries i
JOIN batters b ON i.player_name = b.player_name;
