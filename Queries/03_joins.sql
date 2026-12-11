-- 03 - Joins

-- 1. Find presidents and their vice presidents
-- for administrations starting in or after 2000
SELECT a.ADMIN_NR, a.YEAR_INAUGURATED, 
    a.PRES_NAME AS President, v.VICE_PRES_NAME AS Vice_President
FROM ADMINISTRATION a
JOIN ADMIN_PR_VP v
    ON a.ADMIN_NR = v.ADMIN_NR
    AND a.PRES_NAME = v.PRES_NAME
WHERE a.YEAR_INAUGURATED >= 2000
ORDER BY a.YEAR_INAUGURATED ASC;

-- 2. Count the hobbies of each president
-- LEFT JOIN also includes presidents without hobby records
SELECT p.PRES_NAME, p.PARTY, COUNT(h.HOBBY) AS hobby_count
FROM PRESIDENT p
LEFT JOIN PRES_HOBBY h
    ON p.PRES_NAME = h.PRES_NAME
WHERE p.BIRTH_YEAR >= 1900
GROUP BY p.PRES_NAME, p.PARTY
HAVING COUNT(h.HOBBY) <= 3
ORDER BY hobby_count ASC, p.PRES_NAME ASC;
