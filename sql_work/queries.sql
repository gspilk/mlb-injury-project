SELECT player_name, COUNT(*) AS stints
FROM injuries
GROUP BY player_name ORDER BY stints DESC;

-- SELECT hand, COUNT(DISTINCT(injuries.player_name)) AS pitcher_count, COUNT(*) AS stints, ROUND(COUNT(*) * 1.0 / COUNT(DISTINCT injuries.player_name), 1) AS pitcherstints
-- FROM injuries
-- INNER JOIN pitchers
--     ON injuries.player_name = pitchers.player_name
-- GROUP BY hand;

