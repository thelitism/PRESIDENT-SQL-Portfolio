-- PRESIDENT SQL Portfolio
-- 01 - Basic Queries
-- Database: PRESIDENT (provided in TU Dortmund database coursework)

-- 1. Display the available tables in the database
SHOW TABLES;

-- 2. Inspect the structure of the PRESIDENT table
DESCRIBE PRESIDENT;

-- 3. Display a sample of records from the PRESIDENT table
SELECT *
FROM PRESIDENT
LIMIT 10;

-- 4. Count the total number of presidents
SELECT COUNT(*) AS total_presidents
FROM PRESIDENT;

-- 5. Count presidents by political party
SELECT PARTY, COUNT(*) AS President_Count
FROM PRESIDENT
GROUP BY PARTY
ORDER BY President_Count DESC;
