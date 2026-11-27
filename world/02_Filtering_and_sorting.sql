-- List republics, sorted by continent and then by independence year in descending order
SELECT name, continent, indepYear
FROM country
WHERE governmentForm = 'Republic'
ORDER BY continent, indepYear DESC;


-- Find the five most populated cities in Greece
SELECT name AS city
FROM city
WHERE CountryCode = 'GRC'
ORDER BY Population DESC
LIMIT 0, 5;


-- Find the country codes where Greek is spoken, showing the top two countries by percentage
SELECT CountryCode AS country_code
FROM countrylanguage
WHERE Language = 'Greek'
ORDER BY Percentage DESC
LIMIT 0, 2;


-- Find the country codes where Greek is spoken, starting from the fourth result and returning five results, ordered by percentage in descending order
SELECT CountryCode
FROM countrylanguage
WHERE Language = 'Greek'
ORDER BY Percentage DESC
LIMIT 3, 5;


-- List the cities belonging to Afghanistan, the Czech Republic and Nigeria, ordered by country code
SELECT name
FROM city
WHERE CountryCode IN ('AFG', 'CZE', 'NGA')
ORDER BY CountryCode;


-- Display the cities and their country codes for AFG, CZE and NGA, ordered by country code
SELECT name, CountryCode
FROM city
WHERE CountryCode IN ('AFG', 'CZE', 'NGA')
ORDER BY CountryCode;


-- List all distinct government forms, excluding Republic and Constitutional Monarchy
SELECT DISTINCT GovernmentForm
FROM country
WHERE GovernmentForm NOT IN ('Republic', 'Constitutional Monarchy')
ORDER BY GovernmentForm;


-- Find countries in Africa or Asia with no recorded independence year, a population of at least 100,000, and a surface area either below 10,000 or above 100,000. Sort them by population in descending order
SELECT name AS Country, IndepYear AS 'Independence Year',
       LifeExpectancy, Continent, Population, SurfaceArea
FROM country
WHERE IndepYear IS NULL
  AND Continent IN ('Africa', 'Asia')
  AND (Population >= 100000)
  AND (SurfaceArea < 10000 OR SurfaceArea > 100000)
ORDER BY Population DESC;


-- Countries where their name starts from 'P' (with REGEXP)
SELECT code, name, Continent, Population, LifeExpectancy
FROM country
WHERE name REGEXP '^P';
