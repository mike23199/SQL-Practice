-- Calculate the combined total value of all order lines belonging to orders numbered 10100 to 10199
SELECT SUM(quantityOrdered * priceEach) AS 'total price'
FROM orderdetails
WHERE orderNumber BETWEEN 10100 AND 10199;


-- Calculate the total payments made by each customer in the USA. Also display their city and credit limit
SELECT c.customername AS customer, c.city,
       SUM(p.amount) AS total_amount, c.creditLimit
FROM customers c
JOIN payments p
  ON c.customerNumber = p.customerNumber
WHERE c.country = 'USA'
GROUP BY c.customerNumber;


-- Calculate the total payments made by each customer in the USA or France, ordered by credit limit in descending order
SELECT c.customername AS customer, c.city,
       SUM(p.amount) AS total_amount, c.creditLimit
FROM payments p
JOIN customers c
  ON p.customerNumber = c.customerNumber
WHERE c.country = 'USA' OR c.country = 'France'
GROUP BY c.customerNumber
ORDER BY c.creditLimit DESC;


-- Calculate the total value of each order, rounded to the nearest whole number
SELECT o.orderNumber, c.customerName,
       ROUND(SUM(quantityOrdered * priceEach)) AS amount
FROM orders o
JOIN customers c
  ON o.customerNumber = c.customerNumber
JOIN orderdetails od
  ON o.orderNumber = od.orderNumber
GROUP BY o.orderNumber;


-- Find cities in the USA that have more than one customer, ordered by customer count in descending order
SELECT city, COUNT(*) AS customers
FROM customers
WHERE country = 'USA'
GROUP BY city
HAVING customers > 1
ORDER BY customers DESC;


-- Find the inventory value for each product vendor, returning vendors with a value above 2,500,000
SELECT productVendor, (quantityInStock * buyPrice) AS total_price
FROM products
GROUP BY productVendor
HAVING total_price > 2500000
ORDER BY total_price DESC;


-- Calculate the total inventory value for each product vendor, keeping values above 2,500,000 and sorting them in descending order
SELECT productVendor, SUM(quantityInStock * buyPrice) AS total_price
FROM products
GROUP BY productVendor
HAVING total_price > 2500000
ORDER BY total_price DESC;


-- Count the number of customers in each state, excluding NULL state values
SELECT state, COUNT(*) AS customers
FROM customers
GROUP BY state
HAVING state IS NOT NULL
ORDER BY customers DESC;
