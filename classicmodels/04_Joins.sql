-- Display each product together with its product line description and quantity in stock.
SELECT p.productName, pl.textDescription AS productLine, p.quantityInStock
FROM products AS p
JOIN productlines AS pl
  ON p.productLine = pl.productLine;


-- Total order value using aliases (o, c, od)
SELECT o.orderNumber, c.customerName,
       SUM(quantityOrdered * priceEach) AS amount
FROM orders o
JOIN customers c
  ON o.customerNumber = c.customerNumber
JOIN orderdetails od
  ON o.orderNumber = od.orderNumber
GROUP BY o.orderNumber;


-- Customers and orders with LEFT JOIN (includes customers without orders)
SELECT c.contactFirstName, c.contactLastName, o.orderDate, o.status
FROM customers c
LEFT JOIN orders o
  ON c.customerNumber = o.customerNumber;


-- Employee full name and office city
SELECT CONCAT(e.firstName, ' ', e.lastName) AS fullname, o.city
FROM employees AS e
JOIN offices AS o
  ON e.officeCode = o.officeCode;


-- Unique combinations of office city and customer city via sales representative
SELECT o.city AS office_city, c.city AS customer_city
FROM offices o
JOIN employees e
  ON o.officeCode = e.officeCode
JOIN customers c
  ON c.salesRepEmployeeNumber = e.employeeNumber
GROUP BY o.city, c.city;
