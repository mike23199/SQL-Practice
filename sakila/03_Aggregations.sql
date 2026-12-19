-- Count the total number of films
SELECT COUNT(*) AS total_films
FROM film;

-- Count the number of unique film ratings
SELECT COUNT(DISTINCT rating) AS unique_ratings
FROM film;

-- Calculate the total amount of all payments
SELECT SUM(amount) AS total_revenue
FROM payment;

-- Calculate the average rental rate
SELECT ROUND(AVG(rental_rate), 2) AS average_rental_rate
FROM film;

-- Find the shortest and longest film durations
SELECT
    MIN(length) AS shortest_film,
    MAX(length) AS longest_film
FROM film;

-- Count the number of films for each rating
SELECT
    rating,
    COUNT(*) AS total_films
FROM film
GROUP BY rating;

-- Calculate the average film duration for each rating
SELECT
    rating,
    ROUND(AVG(length), 2) AS average_duration
FROM film
GROUP BY rating;

-- Analyze film count, average duration and maximum replacement cost by rating
SELECT
    rating,
    COUNT(*) AS total_films,
    ROUND(AVG(length), 2) AS average_duration,
    MAX(replacement_cost) AS maximum_replacement_cost
FROM film
GROUP BY rating;

-- Rank film ratings by the number of films
SELECT
    rating,
    COUNT(*) AS total_films
FROM film
GROUP BY rating
ORDER BY total_films DESC;

-- Calculate average film duration by rating for films at least 90 minutes long
SELECT
    rating,
    ROUND(AVG(length), 2) AS average_duration,
    COUNT(*) AS total_films
FROM film
WHERE length >= 90
GROUP BY rating;

-- Find film ratings with more than 100 films
SELECT
    rating,
    COUNT(*) AS total_films
FROM film
GROUP BY rating
HAVING COUNT(*) > 100;

-- Find ratings with more than 50 films costing at least 20 to replace
SELECT
    rating,
    COUNT(*) AS total_films,
    ROUND(AVG(replacement_cost), 2) AS average_replacement_cost
FROM film
WHERE replacement_cost >= 20
GROUP BY rating
HAVING COUNT(*) > 50
ORDER BY total_films DESC;

-- Count films for each combination of rating and duration
SELECT
    rating,
    length,
    COUNT(*) AS total_films
FROM film
GROUP BY rating, length
ORDER BY rating, length;

-- Find film categories containing more than 60 films
SELECT
    category_id,
    COUNT(*) AS total_films
FROM film_category
GROUP BY category_id
HAVING COUNT(*) > 60
ORDER BY total_films DESC;

-- Find customers with more than 30 rental transactions
SELECT
    customer_id,
    COUNT(*) AS total_rentals
FROM rental
GROUP BY customer_id
HAVING COUNT(*) > 30
ORDER BY total_rentals DESC;

-- Find the 10 customers with the highest total payments
SELECT
    customer_id,
    COUNT(*) AS total_payments,
    SUM(amount) AS total_spent,
    ROUND(AVG(amount), 2) AS average_payment
FROM payment
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;

-- Calculate total revenue for each payment date
SELECT
    DATE(payment_date) AS payment_day,
    COUNT(*) AS total_transactions,
    SUM(amount) AS daily_revenue
FROM payment
GROUP BY DATE(payment_date)
ORDER BY payment_day;