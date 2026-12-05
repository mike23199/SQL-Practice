-- Display the full name of each customer's contact person
SELECT CONCAT(contactFirstName, ' ', contactLastName) AS contact_person
FROM customers;


-- List all distinct countries where customers are located
SELECT DISTINCT country AS customers_countries
FROM customers;


-- Calculate the average, maximum and minimum credit limit of customers
SELECT AVG(creditLimit) AS average, MAX(creditLimit) AS max, MIN(creditLimit) AS min
FROM customers;


-- Find companies with a credit limit greater than 100,000
SELECT customerName AS company
FROM customers
WHERE creditLimit > 100000;


-- List employees whose job title is not Sales Rep
SELECT CONCAT(firstName, ' ', lastName) AS full_name
FROM employees
WHERE jobTitle <> 'Sales Rep';


-- Display the phone numbers of offices located in Paris, Tokyo and London
SELECT city, phone
FROM offices
WHERE city = 'Paris' OR city = 'Tokyo' OR city = 'London';


-- Display the full address of every office located in the USA
SELECT CONCAT(addressLine1, ' ', addressLine2, ', ', state, ', ', country) AS address
FROM offices
WHERE country = 'USA';


-- Find customers in the USA whose contact person's last name is Brown
SELECT *
FROM customers
WHERE country = 'USA'
  AND contactLastName = 'Brown';


-- Display the email addresses of employees whose job title is Sales Rep
SELECT email
FROM employees
WHERE jobTitle = 'Sales Rep';
