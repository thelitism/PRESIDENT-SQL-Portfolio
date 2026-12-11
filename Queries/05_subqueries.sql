-- 05 - Subqueries

-- Find presidents who won an election in or after 2000
SELECT PRES_NAME, PARTY, BIRTH_YEAR
FROM PRESIDENT
WHERE PRES_NAME IN (
    SELECT CANDIDATE
    FROM ELECTION
    WHERE ELECTION_YEAR >= 2000
        AND WINNER_LOSER_INDIC = 'W'
        AND CANDIDATE IN (
            SELECT PRES_NAME
            FROM PRESIDENT
      )
)
ORDER BY BIRTH_YEAR;

-- Find presidents born in or after 1900
-- who have no recorded hobbies
SELECT PRES_NAME, BIRTH_YEAR, PARTY
FROM PRESIDENT
WHERE BIRTH_YEAR >= 1900
    AND PRES_NAME NOT IN (
        SELECT PRES_NAME
        FROM PRES_HOBBY
  )
ORDER BY BIRTH_YEAR;

-- Find presidents born in or after 1900
-- who have a marriage record with at least 3 children
SELECT p.PRES_NAME, p.BIRTH_YEAR, p.PARTY
FROM PRESIDENT p
WHERE p.BIRTH_YEAR >= 1900
    AND EXISTS (
        SELECT 1
        FROM PRES_MARRIAGE m
        WHERE m.PRES_NAME = p.PRES_NAME
            AND m.NR_CHILDREN >= 3
  )
ORDER BY p.BIRTH_YEAR;

-- Find vice presidents who never became presidents
SELECT DISTINCT v.VICE_PRES_NAME
FROM ADMIN_PR_VP v
WHERE NOT EXISTS (
    SELECT 1
    FROM PRESIDENT p
    WHERE p.PRES_NAME = v.VICE_PRES_NAME
)
ORDER BY v.VICE_PRES_NAME;
