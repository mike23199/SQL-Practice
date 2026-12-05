-- Find employees who do not report to anyone and display the city of their office
SELECT CONCAT(e2.firstName, ' ', e2.lastName) AS supervisor,
       o.city AS city
FROM employees e1
RIGHT JOIN employees e2
  ON e1.reportsTo = e2.employeeNumber
JOIN offices o
  ON e2.officeCode = o.officeCode
GROUP BY supervisor
HAVING COUNT(e1.employeeNumber) = 0;


-- Total value per order across all statuses, ordered by total descending
SELECT orders.orderNumber, customerName, SUM(quantityOrdered * priceEach) AS total
FROM orders
JOIN customers
  ON orders.customerNumber = customers.customerNumber
JOIN orderdetails
  ON orderdetails.orderNumber = orders.orderNumber
WHERE orders.status = 'Shipped'
GROUP BY orders.orderNumber
UNION
SELECT orders.orderNumber, customerName, SUM(quantityOrdered * priceEach)
FROM orders
JOIN customers
  ON orders.customerNumber = customers.customerNumber
JOIN orderdetails
  ON orderdetails.orderNumber = orders.orderNumber
WHERE orders.status <> 'Shipped'
GROUP BY orders.orderNumber
ORDER BY total DESC;


-- Find the customer(s) with the longest customerName
SELECT customerName
FROM customers
WHERE LENGTH(customerName) = (
    SELECT MAX(LENGTH(customerName))
    FROM customers
);


-- Display products with buyPrice greater than or equal to the average buyPrice, ordered descending
SELECT productName, buyPrice
FROM products
WHERE buyPrice >= (
    SELECT AVG(buyPrice)
    FROM products
)
ORDER BY buyPrice DESC;


-- Find distinct customers who ordered products with buyPrice greater than or equal to the average buyPrice
SELECT DISTINCT customerName
FROM customers
JOIN orders
  ON customers.customerNumber = orders.customerNumber
JOIN orderdetails
  ON orders.orderNumber = orderdetails.orderNumber
JOIN products
  ON products.productCode = orderdetails.productCode
WHERE buyPrice >= (
    SELECT AVG(buyPrice)
    FROM products
)
ORDER BY customerName;