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


-- Healthy days between IL stints (LAG + CASE WHEN)
-- Calendar days, including offseasons; first stint per player has no gap
WITH gaps AS (
    SELECT player_name,
           start_date,
           return_date,
           julianday(start_date) - julianday(LAG(return_date) OVER (PARTITION BY player_name ORDER BY start_date)) AS healthy_days
    FROM injuries
)
SELECT player_name,
       start_date,
       healthy_days,
       CASE
           WHEN healthy_days IS NULL THEN 'first stint'
           WHEN healthy_days < 30 THEN 'quick re-injury'
           WHEN healthy_days < 365 THEN 'within a year'
           ELSE 'over a year'
       END AS gap_type
FROM gaps;

-- Count of stints by gap type (check: first stint = number of players)
WITH gaps AS (
    SELECT player_name,
           start_date,
           return_date,
           julianday(start_date) - julianday(LAG(return_date) OVER (PARTITION BY player_name ORDER BY start_date)) AS healthy_days
    FROM injuries
)
SELECT CASE
           WHEN healthy_days IS NULL THEN 'first stint'
           WHEN healthy_days < 30 THEN 'quick re-injury'
           WHEN healthy_days < 365 THEN 'within a year'
           ELSE 'over a year'
       END AS gap_type,
       COUNT(*) AS stints
FROM gaps
GROUP BY gap_type
ORDER BY stints DESC;

-- Players with 6+ stints and their average stint length (HAVING)
SELECT player_name,
       COUNT(*) AS stints,
       ROUND(AVG(julianday(return_date) - julianday(start_date)), 1) AS avg_days
FROM injuries
GROUP BY player_name
HAVING stints >= 6
ORDER BY stints DESC;

-- Check: match each injury to the pitchers and batters tables (LEFT JOIN).
-- Pitchers show a name in pitcher_match, hitters in hitter_match, and Ohtani in both.
SELECT i.player_name, i.start_date, strftime('%m', i.start_date) AS month,
       p.player_name AS pitcher_match,
       b.player_name AS hitter_match
FROM injuries i
LEFT JOIN pitchers p ON i.player_name = p.player_name
LEFT JOIN batters b ON i.player_name = b.player_name;

-- IL stints by the month they started, split into pitchers and hitters
-- (strftime, two LEFT JOINs, CASE WHEN inside SUM).
-- February, March, and November starts are mostly preseason or offseason placements, not new injuries.
SELECT strftime('%m', i.start_date) AS month,
       SUM(CASE WHEN p.player_name IS NOT NULL THEN 1 ELSE 0 END) AS pitcher_stints,
       SUM(CASE WHEN b.player_name IS NOT NULL THEN 1 ELSE 0 END) AS hitter_stints,
       COUNT(*) AS total_stints
FROM injuries i
LEFT JOIN pitchers p ON i.player_name = p.player_name
LEFT JOIN batters b ON i.player_name = b.player_name
GROUP BY month
ORDER BY month;

-- Self-check: Ohtani's stints (the 4 double-counted above) and the lone November stint (Skubal, 2022).
SELECT player_name, injury, start_date, strftime('%m', start_date) AS month
FROM injuries
WHERE player_name = 'Shohei Ohtani' OR strftime('%m', start_date) = '11';

-- Check: player_name + start_date is unique in injuries (composite primary key); returns no rows.
SELECT player_name, start_date, COUNT(*) AS rows_with_this_pair
FROM injuries
GROUP BY player_name, start_date
HAVING rows_with_this_pair > 1;

-- player_name, injury, start_date, return_date, source

-- Most recent IL stint per player (ROW_NUMBER in a subquery)
SELECT *
FROM(
    SELECT player_name, injury, start_date,
           ROW_NUMBER() OVER (PARTITION BY player_name ORDER BY start_date DESC) AS rn
    FROM injuries
    )ranked
WHERE rn = 1
ORDER BY start_date DESC;

-- Hamstring stints per player (LIKE with wildcards)
SELECT player_name, COUNT(*) as hamstring_count
FROM injuries
WHERE injury LIKE '%hamstring%'
GROUP BY player_name 
ORDER BY hamstring_count DESC;

-- Top 5 players by IL days from stints that started in 2026 (julianday, strftime, LIMIT)
-- Totals include offseason days when the return came after the season
SELECT player_name,SUM((julianday(return_date) - julianday(start_date))) as injury_days, COUNT(*) AS stints
FROM injuries
WHERE strftime('%Y', start_date) = '2026'
GROUP BY player_name
ORDER BY injury_days DESC
LIMIT 5;

-- ACL/MCL/UCL stints per player
SELECT player_name, COUNT(*) as ligament_injury_count
FROM injuries
WHERE ( injury LIKE '%ACL%' OR injury LIKE '%MCL%' OR injury LIKE '%UCL%' OR injury LIKE '%Tommy John%' ) AND injury NOT LIKE '%mono%'
GROUP BY player_name 
ORDER BY ligament_injury_count DESC;

-- Stints by body part (CASE WHEN on injury text; 3 stints left as Other)

SELECT CASE
           WHEN injury LIKE '%elbow%' OR injury LIKE '%UCL %' OR injury LIKE '%Tommy John%' THEN 'ELBOW'
           WHEN injury LIKE '%shoulder%' OR injury LIKE '%rotator cuff%' OR injury LIKE '%scapula%' THEN 'SHOULDER'
           WHEN injury LIKE '%hamstring%' THEN 'HAMSTRING'
           WHEN injury LIKE '%knee%' OR injury LIKE '%ACL%' OR injury LIKE '%MCL%' OR injury LIKE '%patellar%' THEN 'KNEE'
           WHEN injury LIKE '%back%' OR injury LIKE '%lumbar%' OR injury LIKE '%spine%' THEN 'BACK'
           WHEN injury LIKE '%hand%' OR injury LIKE '%finger%' OR injury LIKE '%thumb%' OR injury LIKE '%wrist%' OR injury LIKE '%hamate%' OR injury LIKE '%pinky%' OR injury LIKE '%metacarpal%' THEN 'HAND' 
           WHEN injury LIKE '%hip%' OR injury LIKE '%groin%' OR injury LIKE '%adductor%' OR injury LIKE '%calf%' OR injury LIKE '%quad%' OR injury LIKE '%fibula%' THEN 'LEG/HIP'
           WHEN injury LIKE '%forearm%' OR injury LIKE '%flexor%' OR injury LIKE '%biceps%' OR injury LIKE '%triceps%' OR injury LIKE '%arm fatigue%' THEN 'FOREARM/ARM'
           WHEN injury LIKE '%foot%' OR injury LIKE '%ankle%' OR injury LIKE '%toe%' OR injury LIKE '%heel%' OR injury LIKE '%plantar%' OR injury LIKE '%Achilles%' THEN 'FOOT/ANKLE'
           WHEN injury LIKE '%oblique%' OR injury LIKE '%rib%' OR injury LIKE '%lat %' OR injury LIKE '%hernia%' OR injury LIKE '%side%' THEN 'CORE'
           WHEN injury LIKE '%concussion%'OR injury LIKE '%vision%' OR injury LIKE '%neck%' THEN 'HEAD/NECK'
           ELSE 'OTHER'
       END AS body_part,
       COUNT(*) AS body_part_injuries
FROM injuries
GROUP BY body_part
ORDER BY body_part_injuries DESC;