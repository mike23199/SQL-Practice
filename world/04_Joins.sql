-- Count the number of cities in each continent
SELECT Continent, COUNT(name) AS total_cities
FROM country
JOIN city
  ON country.Code = city.CountryCode
GROUP BY Continent;


-- Display each country's name, its languages and the percentage of the population speaking each language
SELECT country.Name, countrylanguage.Language, countrylanguage.Percentage
FROM country
JOIN countrylanguage
  ON country.Code = countrylanguage.CountryCode;

-- Display all countries along with their capital city (including countries without a capital)
SELECT cn.Name AS country,
       ct.Name AS capital
FROM country cn
LEFT JOIN city ct
  ON cn.Capital = ct.ID
ORDER BY cn.Name;