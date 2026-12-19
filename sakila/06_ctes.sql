-- Find customers with total payments greater than 100
WITH customer_totals AS (
    SELECT
        customer_id,
        SUM(amount) AS total_amount
    FROM payment
    GROUP BY customer_id
)
SELECT
    customer_id,
    total_amount
FROM customer_totals
WHERE total_amount > 100
ORDER BY total_amount DESC;

-- Find films longer than the average film length
WITH average_length AS (
    SELECT
        AVG(length) AS avg_length
    FROM film
)
SELECT
    f.film_id,
    f.title,
    f.length
FROM film f
CROSS JOIN average_length al
WHERE f.length > al.avg_length
ORDER BY f.length DESC;

-- Find the number of rentals for each customer
WITH customer_rentals AS (
    SELECT
        customer_id,
        COUNT(*) AS total_rentals
    FROM rental
    GROUP BY customer_id
)
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COALESCE(cr.total_rentals, 0) AS total_rentals
FROM customer c
LEFT JOIN customer_rentals cr
    ON c.customer_id = cr.customer_id
ORDER BY total_rentals DESC;

-- Calculate total payments for each customer
WITH customer_payments AS (
    SELECT
        customer_id,
        SUM(amount) AS total_payments
    FROM payment
    GROUP BY customer_id
)
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    cp.total_payments
FROM customer c
INNER JOIN customer_payments cp
    ON c.customer_id = cp.customer_id
ORDER BY cp.total_payments DESC;

-- Find customers with payments above the average
-- total payments across all customers
WITH customer_totals AS (
    SELECT
        customer_id,
        SUM(amount) AS total_amount
    FROM payment
    GROUP BY customer_id
),
average_total AS (
    SELECT
        AVG(total_amount) AS avg_amount
    FROM customer_totals
)
SELECT
    ct.customer_id,
    ct.total_amount,
    at.avg_amount
FROM customer_totals ct
CROSS JOIN average_total at
WHERE ct.total_amount > at.avg_amount
ORDER BY ct.total_amount DESC;

-- Find the top 10 customers by number of rentals
WITH customer_rentals AS (
    SELECT
        customer_id,
        COUNT(*) AS total_rentals
    FROM rental
    GROUP BY customer_id
)
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    cr.total_rentals
FROM customer_rentals cr
INNER JOIN customer c
    ON cr.customer_id = c.customer_id
ORDER BY cr.total_rentals DESC
LIMIT 10;

-- Find categories with more than 50 rentals
WITH category_rentals AS (
    SELECT
        c.category_id,
        c.name AS category_name,
        COUNT(r.rental_id) AS total_rentals
    FROM category c
    INNER JOIN film_category fc
        ON c.category_id = fc.category_id
    INNER JOIN inventory i
        ON fc.film_id = i.film_id
    INNER JOIN rental r
        ON i.inventory_id = r.inventory_id
    GROUP BY
        c.category_id,
        c.name
)
SELECT
    category_name,
    total_rentals
FROM category_rentals
WHERE total_rentals > 50
ORDER BY total_rentals DESC;

-- Find films that have never been rented
-- Include films without inventory
WITH film_rentals AS (
    SELECT
        f.film_id,
        f.title,
        COUNT(r.rental_id) AS total_rentals
    FROM film f
    LEFT JOIN inventory i
        ON f.film_id = i.film_id
    LEFT JOIN rental r
        ON i.inventory_id = r.inventory_id
    GROUP BY
        f.film_id,
        f.title
)
SELECT
    film_id,
    title,
    total_rentals
FROM film_rentals
WHERE total_rentals = 0;

-- 6.1 Calculate monthly revenue
WITH monthly_revenue AS (
    SELECT
        YEAR(payment_date) AS payment_year,
        MONTH(payment_date) AS payment_month,
        SUM(amount) AS total_revenue
    FROM payment
    GROUP BY
        YEAR(payment_date),
        MONTH(payment_date)
)
SELECT
    payment_year,
    payment_month,
    total_revenue
FROM monthly_revenue
ORDER BY
    payment_year,
    payment_month;

-- 6.2 Find the top 10 customers by revenue
WITH customer_revenue AS (
    SELECT
        c.customer_id,
        c.first_name,
        c.last_name,
        SUM(p.amount) AS total_revenue
    FROM customer c
    INNER JOIN payment p
        ON c.customer_id = p.customer_id
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name
)
SELECT
    customer_id,
    first_name,
    last_name,
    total_revenue
FROM customer_revenue
ORDER BY total_revenue DESC
LIMIT 10;

-- 6.3 Find the top 5 categories by revenue
WITH category_revenue AS (
    SELECT
        c.category_id,
        c.name AS category_name,
        SUM(p.amount) AS total_revenue
    FROM category c
    INNER JOIN film_category fc
        ON c.category_id = fc.category_id
    INNER JOIN inventory i
        ON fc.film_id = i.film_id
    INNER JOIN rental r
        ON i.inventory_id = r.inventory_id
    INNER JOIN payment p
        ON r.rental_id = p.rental_id
    GROUP BY
        c.category_id,
        c.name
)
SELECT
    category_name,
    total_revenue
FROM category_revenue
ORDER BY total_revenue DESC
LIMIT 5;

-- 6.4 Compare each customer's revenue with the average
WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(amount) AS total_revenue
    FROM payment
    GROUP BY customer_id
),
average_revenue AS (
    SELECT
        AVG(total_revenue) AS avg_revenue
    FROM customer_revenue
)
SELECT
    cr.customer_id,
    cr.total_revenue,
    ar.avg_revenue,
    ROUND(
        cr.total_revenue - ar.avg_revenue,
        2
    ) AS difference_from_average
FROM customer_revenue cr
CROSS JOIN average_revenue ar
ORDER BY difference_from_average DESC;

-- 6.5 Find months with revenue greater than 1000
WITH monthly_revenue AS (
    SELECT
        YEAR(payment_date) AS payment_year,
        MONTH(payment_date) AS payment_month,
        SUM(amount) AS total_revenue
    FROM payment
    GROUP BY
        YEAR(payment_date),
        MONTH(payment_date)
)
SELECT
    payment_year,
    payment_month,
    total_revenue
FROM monthly_revenue
WHERE total_revenue > 1000
ORDER BY total_revenue DESC;

-- Generate numbers from 1 to 10
WITH RECURSIVE numbers AS (
    -- Initial query
    SELECT 1 AS number
    UNION ALL
    -- Recursive query
    SELECT number + 1
    FROM numbers
    WHERE number < 10
)
SELECT
    number
FROM numbers;