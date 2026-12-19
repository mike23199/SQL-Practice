-- Display all columns and rows from the film table
SELECT *
FROM film;

-- Display film title, duration and rental rate
SELECT title, length, rental_rate
FROM film;

-- Rename columns using aliases
SELECT
    title AS film_title,
    length AS duration_minutes,
    rental_rate AS rental_price
FROM film;

-- Display all unique film ratings
SELECT DISTINCT rating
FROM film;

-- Display the first name, last name and e-mail of customers
SELECT first_name, last_name, email
FROM customer;

-- Display unique languages
SELECT DISTINCT name AS language_name
FROM language;

-- Display unique combinations of film length and rental rate
SELECT DISTINCT length, rental_rate
FROM film;

-- Calculate the total cost of each film
SELECT
    title,
    rental_rate,
    replacement_cost,
    rental_rate + replacement_cost AS total_cost
FROM film;

-- Display only the first 10 films
SELECT title, release_year, rental_rate
FROM film
LIMIT 10;

-- Convert film duration from minutes to hours
SELECT
    title,
    length AS duration_minutes,
    ROUND(length / 60, 2) AS duration_hours
FROM film;
