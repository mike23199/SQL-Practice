-- Find films longer than the average film length
SELECT
    title,
    length
FROM film
WHERE length > (
    SELECT AVG(length)
    FROM film
);

-- Find films with the highest replacement cost
SELECT
    title,
    replacement_cost
FROM film
WHERE replacement_cost = (
    SELECT MAX(replacement_cost)
    FROM film
);

-- Find payments greater than the average payment
SELECT
    payment_id,
    customer_id,
    amount
FROM payment
WHERE amount > (
    SELECT AVG(amount)
    FROM payment
);

-- Find customers who have rented at least one film
SELECT
    customer_id,
    first_name,
    last_name
FROM customer
WHERE customer_id IN (
    SELECT customer_id
    FROM rental
);

-- Find customers who have never rented a film
SELECT
    customer_id,
    first_name,
    last_name
FROM customer
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM rental
);

-- Find films that have been rented
SELECT
    film_id,
    title
FROM film
WHERE film_id IN (
    SELECT i.film_id
    FROM inventory i
    INNER JOIN rental r
        ON i.inventory_id = r.inventory_id
);

-- Find customers who have made at least one payment
SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM customer c
WHERE EXISTS (
    SELECT 1
    FROM payment p
    WHERE p.customer_id = c.customer_id
);

-- Find films that have never been rented
SELECT
    f.film_id,
    f.title
FROM film f
WHERE NOT EXISTS (
    SELECT 1
    FROM inventory i
    INNER JOIN rental r
        ON i.inventory_id = r.inventory_id
    WHERE i.film_id = f.film_id
);

-- Find customers with more than 20 rentals
SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM customer c
WHERE (
    SELECT COUNT(*)
    FROM rental r
    WHERE r.customer_id = c.customer_id
) > 20;

-- Find payments greater than the average payment
-- of the same customer
SELECT
    p.payment_id,
    p.customer_id,
    p.amount
FROM payment p
WHERE p.amount > (
    SELECT AVG(p2.amount)
    FROM payment p2
    WHERE p2.customer_id = p.customer_id
);

-- Find films with a replacement cost higher than
-- the average replacement cost of their category
SELECT
    f.film_id,
    f.title,
    f.replacement_cost,
    fc.category_id
FROM film f
INNER JOIN film_category fc
    ON f.film_id = fc.film_id
WHERE f.replacement_cost > (
    SELECT AVG(f2.replacement_cost)
    FROM film f2
    INNER JOIN film_category fc2
        ON f2.film_id = fc2.film_id
    WHERE fc2.category_id = fc.category_id
);

-- Find customers with total payments greater than 100
SELECT
    customer_totals.customer_id,
    customer_totals.total_amount
FROM (
    SELECT
        customer_id,
        SUM(amount) AS total_amount
    FROM payment
    GROUP BY customer_id
) AS customer_totals
WHERE customer_totals.total_amount > 100;

-- Find films with more rentals than the average
-- number of rentals per film
-- Films with zero rentals are also included
SELECT
    film_totals.film_id,
    film_totals.title,
    film_totals.total_rentals
FROM (
    SELECT
        f.film_id,
        f.title,
        COUNT(r.rental_id) AS total_rentals
    FROM film f
    LEFT JOIN inventory i
        ON f.film_id = i.film_id
    LEFT JOIN rental r
        ON i.inventory_id = r.inventory_id
    GROUP BY f.film_id, f.title
) AS film_totals
WHERE film_totals.total_rentals > (
    SELECT AVG(all_film_totals.total_rentals)
    FROM (
        SELECT
            f2.film_id,
            COUNT(r2.rental_id) AS total_rentals
        FROM film f2
        LEFT JOIN inventory i2
            ON f2.film_id = i2.film_id
        LEFT JOIN rental r2
            ON i2.inventory_id = r2.inventory_id
        GROUP BY f2.film_id
    ) AS all_film_totals
);

-- Find customers whose total payments are higher
-- than the average total payments across all customers
-- Customers with zero payments are included in the average
SELECT
    customer_totals.customer_id,
    customer_totals.total_amount
FROM (
    SELECT
        c.customer_id,
        COALESCE(SUM(p.amount), 0) AS total_amount
    FROM customer c
    LEFT JOIN payment p
        ON c.customer_id = p.customer_id
    GROUP BY c.customer_id
) AS customer_totals
WHERE customer_totals.total_amount > (
    SELECT AVG(all_customer_totals.total_amount)
    FROM (
        SELECT
            c2.customer_id,
            COALESCE(SUM(p2.amount), 0) AS total_amount
        FROM customer c2
        LEFT JOIN payment p2
            ON c2.customer_id = p2.customer_id
        GROUP BY c2.customer_id
    ) AS all_customer_totals
);