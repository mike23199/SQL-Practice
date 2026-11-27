-- Find countries whose independence year is earlier than the independence year of every European country, ignoring NULL values
SELECT name, IndepYear
FROM country
WHERE IndepYear < ALL (
    SELECT IndepYear
    FROM country
    WHERE continent = 'Europe'
      AND IndepYear IS NOT NULL
);


-- Count the cities in each continent and return only continents with fewer cities than the combined number of cities in China and India
SELECT Continent, COUNT(city.name) AS cities
FROM country
JOIN city
  ON country.Code = city.CountryCode
GROUP BY Continent
HAVING cities < ALL (
    SELECT COUNT(city.Name)
    FROM country
    JOIN city
      ON country.Code = city.CountryCode
    WHERE country.Name = 'China'
       OR country.Name = 'India'
);


-- Display the capital city and the largest city of each country, identifying each result as either Capital or Largest City
SELECT cn.Name AS country,
       ct.Name AS city,
       ct.Population,
       'Capital' AS description
FROM country cn
JOIN city ct
  ON cn.Capital = ct.ID
UNION
SELECT cn.Name AS country,
       ct.Name AS city,
       ct.Population,
       'Largest City' AS description
FROM country cn
JOIN city ct
  ON cn.Code = ct.CountryCode
WHERE ct.Population = (
    SELECT MAX(ct2.Population)
    FROM city ct2
    WHERE ct2.CountryCode = cn.Code
);


-- Display the capital city and the largest city of every country, using a correlated subquery and sorting the results
SELECT cn.Name AS country, ct.Name AS city, ct.Population, 'Capital' AS description
FROM country cn
LEFT JOIN city ct
  ON cn.Capital = ct.ID
UNION
SELECT cn.Name AS country, ct.Name AS city, ct.Population, 'Largest City' AS description
FROM country cn
LEFT JOIN city ct
  ON cn.Code = ct.CountryCode
WHERE ct.Population = (
    SELECT MAX(ct2.Population)
    FROM city ct2
    WHERE ct2.CountryCode = cn.Code
)
ORDER BY 1, 4;
