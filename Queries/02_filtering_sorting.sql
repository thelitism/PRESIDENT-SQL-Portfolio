-- 02 - Filtering and Sorting

-- 1. Find presidents born in or after 1900
SELECT PRES_NAME, BIRTH_YEAR, STATE_BORN
FROM PRESIDENT
WHERE BIRTH_YEAR >= 1900
ORDER BY BIRTH_YEAR ASC;

-- 2. Find presidents who belonged to the Democratic or Republican party
SELECT PRES_NAME, PARTY
FROM PRESIDENT
WHERE PARTY IN ('Democratic', 'Republican')
ORDER BY PARTY ASC, PRES_NAME ASC;

-- 3. Find presidents whose death age is unknown (NULL)
SELECT PRES_NAME, BIRTH_YEAR, PARTY
FROM PRESIDENT
WHERE DEATH_AGE IS NULL
ORDER BY BIRTH_YEAR ASC;
