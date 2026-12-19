-- Display customer names and their addresses
SELECT
    c.first_name,
    c.last_name,
    a.address
FROM customer c
INNER JOIN address a
    ON c.address_id = a.address_id;
    
-- Display customers with their city and country
SELECT
    c.first_name,
    c.last_name,
    a.address,
    ci.city,
    co.country
FROM customer c
INNER JOIN address a
    ON c.address_id = a.address_id
INNER JOIN city ci
    ON a.city_id = ci.city_id
INNER JOIN country co
    ON ci.country_id = co.country_id;

-- Find customers located in London
SELECT
    c.first_name,
    c.last_name,
    ci.city
FROM customer c
INNER JOIN address a
    ON c.address_id = a.address_id
INNER JOIN city ci
    ON a.city_id = ci.city_id
WHERE ci.city = 'London';


-- Count customers in each country
SELECT
    co.country,
    COUNT(c.customer_id) AS total_customers
FROM customer c
INNER JOIN address a
    ON c.address_id = a.address_id
INNER JOIN city ci
    ON a.city_id = ci.city_id
INNER JOIN country co
    ON ci.country_id = co.country_id
GROUP BY co.country
ORDER BY total_customers DESC;

-- Display all customers and their rental records
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    r.rental_id,
    r.rental_date
FROM customer c
LEFT JOIN rental r
    ON c.customer_id = r.customer_id;
    
-- Find customers who have never rented a film
SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM customer c
LEFT JOIN rental r
    ON c.customer_id = r.customer_id
WHERE r.rental_id IS NULL;

-- Display all addresses and their associated customers
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    a.address
FROM customer c
RIGHT JOIN address a
    ON c.address_id = a.address_id;
    

-- Display rental transactions with customer and film information
SELECT
    r.rental_id,
    r.rental_date,
    c.first_name,
    c.last_name,
    f.title
FROM rental r
INNER JOIN customer c
    ON r.customer_id = c.customer_id
INNER JOIN inventory i
    ON r.inventory_id = i.inventory_id
INNER JOIN film f
    ON i.film_id = f.film_id;
    
-- Calculate total revenue for each film category
SELECT
    c.name AS category_name,
    COUNT(p.payment_id) AS total_payments,
    ROUND(SUM(p.amount), 2) AS total_revenue,
    ROUND(AVG(p.amount), 2) AS average_payment
FROM payment p
INNER JOIN rental r
    ON p.rental_id = r.rental_id
INNER JOIN inventory i
    ON r.inventory_id = i.inventory_id
INNER JOIN film_category fc
    ON i.film_id = fc.film_id
INNER JOIN category c
    ON fc.category_id = c.category_id
GROUP BY c.category_id, c.name
ORDER BY total_revenue DESC;

-- Count movies per actor
SELECT
    a.actor_id,
    CONCAT(a.first_name, ' ', a.last_name) AS actor_name,
    COUNT(DISTINCT f.film_id) AS total_movies
FROM actor a
INNER JOIN film_actor fa
    ON a.actor_id = fa.actor_id
INNER JOIN film f
    ON fa.film_id = f.film_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY total_movies DESC;

-- Find unique film categories for Julia Fawcett
SELECT DISTINCT c.name AS category_name
FROM actor a
INNER JOIN film_actor fa
    ON a.actor_id = fa.actor_id
INNER JOIN film_category fc
    ON fa.film_id = fc.film_id
INNER JOIN category c
    ON fc.category_id = c.category_id
WHERE a.first_name = 'JULIA'
  AND a.last_name = 'FAWCETT';