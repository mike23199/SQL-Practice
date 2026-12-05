-- Find all payments made by customer 398 during 2004, ordered by payment date
SELECT checkNumber, paymentDate, amount
FROM payments
WHERE customerNumber = 398
  AND (paymentDate >= '2004-01-01' AND paymentDate <= '2004-12-31')
ORDER BY paymentDate;


-- Find payments between 5,000 and 15,000 made during 2004, ordered by payment amount
SELECT *
FROM payments
WHERE (amount >= 5000 AND amount <= 15000)
  AND (paymentDate >= '2004-01-01' AND paymentDate <= '2004-12-31')
ORDER BY amount;


-- Find customers in Italy, the USA or Spain whose credit limit is between 100,000 and 120,000. Order the results by country and credit limit in descending order
SELECT customerName, country, creditLimit
FROM customers
WHERE (country = 'Italy' OR country = 'USA' OR country = 'Spain')
  AND (creditLimit BETWEEN 100000 AND 120000)
ORDER BY country, creditLimit DESC;


-- Calculate the total value of each order line for orders numbered 10100 to 10199
SELECT quantityOrdered, priceEach, quantityOrdered * priceEach AS 'total price'
FROM orderdetails
WHERE orderNumber BETWEEN 10100 AND 10199;


-- Find the five most expensive products by buy price, belonging to the Vintage Cars or Planes product lines and having scales 1:18, 1:32 or 1:50
SELECT productName
FROM products
WHERE productLine IN ('vintage cars', 'planes')
  AND productScale IN ('1:18', '1:32', '1:50')
ORDER BY buyPrice DESC
LIMIT 5;


-- Find offices in Japan or the UK that do not have a state value recorded
SELECT city, phone, postalCode
FROM offices
WHERE state IS NULL
  AND country IN ('Japan', 'UK');


-- Calculate a custom selling price using POWER and TRUNCATE, and compute total potential profit
SELECT productName, quantityInStock, buyPrice,
       TRUNCATE(1.1 * POWER(buyPrice, 1.1), 2) AS sellPrice,
       (TRUNCATE(TRUNCATE(1.1 * POWER(buyPrice, 1.1), 2) - buyPrice, 2) * quantityInStock) AS profit
FROM products;


-- Remove corporate suffixes (Ltd., Co., Inc.) from the end of customer names using CASE
SELECT 
    CASE SUBSTRING_INDEX(customerName, ' ', -1)
        WHEN 'Ltd.' THEN LEFT(customerName, LENGTH(customerName) - 5)
        WHEN 'Co.'  THEN LEFT(customerName, LENGTH(customerName) - 4)
        WHEN 'Inc.' THEN LEFT(customerName, LENGTH(customerName) - 5)
        ELSE customerName
    END AS customerName
FROM customers;


-- Product codes delivered after the required date
SELECT DISTINCT p.productCode
FROM products p
JOIN orderdetails o
  ON p.productCode = o.productCode
JOIN orders
  ON o.orderNumber = orders.orderNumber
WHERE shippedDate > requiredDate;


-- Find customers in the USA or the UK whose contact person's last name is Brown
SELECT *
FROM customers
WHERE (country = 'USA' OR country = 'UK')
  AND contactLastName = 'Brown';


-- Orders expected to arrive late (shippedDate + 3 days > requiredDate) with a late flag
SELECT *,
       DATE_ADD(shippedDate, INTERVAL 3 DAY) AS latest_arrival,
       CASE
           WHEN DATE_ADD(shippedDate, INTERVAL 3 DAY) > requiredDate THEN 1
           ELSE 0
       END AS late_flag
FROM orders
WHERE (
    CASE
        WHEN DATE_ADD(shippedDate, INTERVAL 3 DAY) > requiredDate THEN 1
        ELSE 0
    END
) = 1;
-- WHERE DATE_ADD(shippedDate, INTERVAL 3 DAY) > requiredDate;

-- 2004 orders with product and customer details
SELECT o.orderDate,
       o.orderNumber,
       od.quantityOrdered,
       od.priceEach,
       p.productName,
       p.productLine,
       p.buyPrice,
       c.city,
       c.country
FROM orders o
JOIN orderdetails od
  ON o.orderNumber = od.orderNumber
JOIN products p
  ON p.productCode = od.productCode
JOIN customers c
  ON c.customerNumber = o.customerNumber
WHERE YEAR(o.orderDate) = 2004;
