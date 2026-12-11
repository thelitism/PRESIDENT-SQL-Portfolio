-- 04 - Aggregations

-- Count how many different political parties
-- are represented among presidents born in each state
SELECT STATE_BORN, COUNT(DISTINCT PARTY) AS party_count
FROM PRESIDENT
GROUP BY STATE_BORN
HAVING COUNT(DISTINCT PARTY) >= 2
ORDER BY party_count DESC;


-- 2. Compare presidential service duration across political parties
-- Only include parties with at least 3 presidents
SELECT PARTY, COUNT(*) AS President_Count,
    ROUND(AVG(YEARS_SERV), 2) AS avg_years_served,
    MAX(YEARS_SERV) AS Longest_Service,
    MIN(YEARS_SERV) AS Shortest_Service
FROM PRESIDENT
GROUP BY PARTY
HAVING COUNT(*) >= 3
ORDER BY avg_years_served ASC;


-- 3. Calculate minimum, maximum and average death age
-- for presidents born in each state
SELECT STATE_BORN,
    MIN(DEATH_AGE) AS min_death_age,
    MAX(DEATH_AGE) AS max_death_age,
    ROUND(AVG(DEATH_AGE), 2) AS avg_death_age,
    COUNT(DEATH_AGE) AS known_death_ages
FROM PRESIDENT
GROUP BY STATE_BORN
ORDER BY STATE_BORN;