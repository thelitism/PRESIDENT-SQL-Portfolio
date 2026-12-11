-- 06 - Set Operations

-- Find presidents who either had a Poker hobby
-- or had at least 5 children
SELECT p.PRES_NAME, p.PARTY, 'Poker hobby' AS reason
FROM PRESIDENT p
JOIN PRES_HOBBY h
    ON p.PRES_NAME = h.PRES_NAME
WHERE h.HOBBY = 'Poker'

UNION

SELECT p.PRES_NAME, p.PARTY, 'At least 5 children' AS reason
FROM PRESIDENT p
JOIN PRES_MARRIAGE m
    ON p.PRES_NAME = m.PRES_NAME
WHERE p.BIRTH_YEAR >= 1900
    AND m.NR_CHILDREN >= 5
ORDER BY PRES_NAME;



-- Find election candidates who never became presidents
SELECT CANDIDATE
FROM ELECTION
WHERE ELECTION_YEAR >= 1900

EXCEPT

SELECT PRES_NAME
FROM PRESIDENT

ORDER BY CANDIDATE ASC;
