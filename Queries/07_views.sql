-- 07 - Views

-- Create or replace a view combining
-- presidents, their hobbies and number of children
CREATE OR REPLACE VIEW PresidentFamilyHobbies AS
SELECT DISTINCT p.PRES_NAME, p.BIRTH_YEAR, p.PARTY,
    h.HOBBY, m.NR_CHILDREN
FROM PRESIDENT p
JOIN PRES_HOBBY h
    ON p.PRES_NAME = h.PRES_NAME
JOIN PRES_MARRIAGE m
    ON p.PRES_NAME = m.PRES_NAME
WHERE p.BIRTH_YEAR >= 1900
    AND m.NR_CHILDREN >= 3;

-- Display the contents of the view
SELECT *
FROM PresidentFamilyHobbies
ORDER BY BIRTH_YEAR;
