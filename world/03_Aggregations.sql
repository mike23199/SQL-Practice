-- City population statistics by country code
SELECT CountryCode, COUNT(*) AS cities, SUM(Population) AS total_population, AVG(Population) AS avg_population
FROM city
GROUP BY CountryCode;


-- Number of countries per language (descending order)
SELECT language, COUNT(*) AS countries
FROM countrylanguage
GROUP BY Language
ORDER BY countries DESC;


-- Statistics for European countries grouped by government form
SELECT GovernmentForm, COUNT(*) AS countries, MAX(GNP), AVG(LifeExpectancy), SUM(SurfaceArea)
FROM country
WHERE Continent = 'Europe'
GROUP BY GovernmentForm;


-- City count and population statistics per country with a grand total (WITH ROLLUP)
SELECT CountryCode, COUNT(name) AS cities, SUM(Population) AS total_population, AVG(Population) AS avg_population
FROM city
GROUP BY CountryCode WITH ROLLUP;

-- Display languages spoken in more than 10 countries, ordered by country count
SELECT Language,
       COUNT(*) AS countries
FROM countrylanguage
GROUP BY Language
HAVING COUNT(*) > 10
ORDER BY countries DESC;
