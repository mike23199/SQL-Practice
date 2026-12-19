-- Display films with a PG-13 rating
SELECT title, rating
FROM film
WHERE rating = 'PG-13';

-- Find long films with a low rental rate
SELECT title, length, rental_rate
FROM film
WHERE length > 120
    AND rental_rate <= 3;

-- Find G or PG films longer than 100 minutes
SELECT title, rating, length
FROM film
WHERE (rating = 'G' OR rating = 'PG')
    AND length > 100;

-- Exclude films with R and NC-17 ratings
SELECT title, rating
FROM film
WHERE rating NOT IN ('R', 'NC-17');

-- Find customers with specific first names
SELECT customer_id, first_name, last_name
FROM customer
WHERE first_name IN ('MARY', 'PATRICIA', 'LINDA');

-- Find films with a duration between 60 and 90 minutes
SELECT title, length
FROM film
WHERE length BETWEEN 60 AND 90;

-- Find films whose titles start with A
SELECT title
FROM film
WHERE title LIKE 'A%';

-- Titles ending with A
SELECT title
FROM film
WHERE title LIKE '%A';

-- Titles containing LOVE
SELECT title
FROM film
WHERE title LIKE '%LOVE%';

-- Titles with A as the second character
SELECT title
FROM film
WHERE title LIKE '_A%';

-- Find films containing specific words in their descriptions
SELECT title, description
FROM film
WHERE description REGEXP 'BORING|LOVE|DOCUMENTARY';

-- Find addresses with a second address line
SELECT address_id, address, address2
FROM address
WHERE address2 IS NOT NULL;

-- Sort films by duration from longest to shortest
SELECT title, length
FROM film
ORDER BY length DESC;

-- Sort films by rental rate and duration
SELECT title, rental_rate, length
FROM film
ORDER BY rental_rate DESC, length ASC;

-- Find the 10 longest films
SELECT title, length
FROM film
ORDER BY length DESC
LIMIT 10;

-- Films with duration 60-90 minutes, not R/NC-17, replacement cost <= 14,
-- descriptions that contains words boring/love/documentary and categories Travel/Family/Comedy/Classics
SELECT f.title, f.rating, f.length, f.description, f.replacement_cost, c.name AS category
FROM film f
JOIN film_category fc
  ON f.film_id = fc.film_id
JOIN category c
  ON fc.category_id = c.category_id
WHERE f.rating NOT IN ('R', 'NC-17')
  AND f.length BETWEEN 60 AND 90
  AND (f.description REGEXP 'boring' OR f.description REGEXP 'love' OR f.description REGEXP 'documentary')
  AND f.replacement_cost <= 14
  AND c.name IN ('Travel', 'Family', 'Comedy', 'Classics');
