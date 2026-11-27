-- List all distinct continents
SELECT DISTINCT continent
FROM country;


-- Calculate how many years have passed since each country's independence, using 2026 as the reference year
SELECT name AS country, 2026 - IndepYear AS years_free
FROM country;


-- Find the independence year of Greece
SELECT name, IndepYear
FROM country
WHERE name = 'Greece';


-- Display the head of state of every country, together with the country's name
SELECT CONCAT(HeadOfState, ' of ', name) AS ruler
FROM country;


-- Display the head of state of Greece, together with the country's name
SELECT CONCAT(HeadOfState, ' of ', name) AS ruler
FROM country
WHERE name = 'Greece';
