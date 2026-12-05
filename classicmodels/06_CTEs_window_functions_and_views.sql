-- Total sales value by order, customer city/country, product line, and office city/country (CTE + multi-table JOIN)
WITH main_cte AS (
    SELECT t1.orderNumber,
           t2.productCode,
           t2.quantityOrdered,
           t2.priceEach,
           t2.quantityOrdered * t2.priceEach AS sales_value,
           t3.city AS customer_city,
           t3.country AS customer_country,
           t4.productLine AS product_line,
           t6.city AS office_city,
           t6.country AS office_country
    FROM orders t1
    INNER JOIN orderdetails t2
      ON t1.orderNumber = t2.orderNumber
    INNER JOIN customers t3
      ON t1.customerNumber = t3.customerNumber
    INNER JOIN products t4
      ON t2.productCode = t4.productCode
    INNER JOIN employees t5
      ON t3.salesRepEmployeeNumber = t5.employeeNumber
    INNER JOIN offices t6
      ON t5.officeCode = t6.officeCode
)
SELECT orderNumber,
       customer_city,
       customer_country,
       product_line,
       office_city,
       office_country,
       SUM(sales_value) AS sales_value
FROM main_cte
GROUP BY orderNumber,
         customer_city,
         customer_country,
         product_line,
         office_city,
         office_country;


-- Αθροιστικές πωλήσεις ανά πελάτη σε χρονολογική σειρά (CTE + Window Function)
WITH cte_sales AS (
    SELECT t1.orderDate,
           t1.customerNumber,
           t1.orderNumber,
           t3.customerName,
           t2.productCode,
           t3.creditLimit,
           t2.quantityOrdered * t2.priceEach AS sales_value
    FROM orders t1
    INNER JOIN orderdetails t2
      ON t1.orderNumber = t2.orderNumber
    INNER JOIN customers t3
      ON t1.customerNumber = t3.customerNumber
),
running_total_sales_cte AS (
    SELECT orderDate,
           orderNumber,
           customerNumber,
           customerName,
           creditLimit,
           SUM(sales_value) AS sales_value
    FROM cte_sales
    GROUP BY orderDate,
             orderNumber,
             customerNumber,
             customerName,
             creditLimit
)
SELECT *,
       SUM(sales_value) OVER (PARTITION BY customerNumber ORDER BY orderDate) AS running_total_sales
FROM running_total_sales_cte;


-- Match customer payments within the window between consecutive orders using LEAD and CASE WHEN, with running totals for customer 103
WITH cte_sales AS (
    SELECT t1.orderDate,
           t1.customerNumber,
           t1.orderNumber,
           t3.customerName,
           t2.productCode,
           t3.creditLimit,
           t2.quantityOrdered * t2.priceEach AS sales_value
    FROM orders t1
    INNER JOIN orderdetails t2
      ON t1.orderNumber = t2.orderNumber
    INNER JOIN customers t3
      ON t1.customerNumber = t3.customerNumber
),
running_total_sales_cte AS (
    SELECT *,
           LEAD(orderDate) OVER (PARTITION BY customerNumber ORDER BY orderDate) AS next_order_date
    FROM (
        SELECT orderDate,
               orderNumber,
               customerNumber,
               customerName,
               creditLimit,
               SUM(sales_value) AS sales_value
        FROM cte_sales
        GROUP BY orderDate,
                 orderNumber,
                 customerNumber,
                 customerName,
                 creditLimit
    ) subquery
),
payments_cte AS (
    SELECT *,
           SUM(amount) OVER (PARTITION BY customerNumber ORDER BY paymentDate) AS running_total_payments
    FROM payments
)
SELECT *,
       SUM(sales_value) OVER (PARTITION BY t1.customerNumber ORDER BY orderDate) AS running_total_sales
FROM running_total_sales_cte t1
LEFT JOIN payments_cte t2
  ON t1.customerNumber = t2.customerNumber
 AND t2.paymentDate BETWEEN t1.orderDate AND CASE
                                                 WHEN t1.next_order_date IS NULL THEN CURRENT_DATE
                                                 ELSE t1.next_order_date
                                             END
WHERE t1.customerNumber = 103;


-- Calculate running total sales, running total payments, and estimated balance owed (money_owed) per customer and order
WITH cte_sales AS (
WITH cte_sales AS (
    SELECT t1.orderDate,
           t1.customerNumber,
           t1.orderNumber,
           t3.customerName,
           t2.productCode,
           t3.creditLimit,
           t2.quantityOrdered * t2.priceEach AS sales_value
    FROM orders t1
    INNER JOIN orderdetails t2
      ON t1.orderNumber = t2.orderNumber
    INNER JOIN customers t3
      ON t1.customerNumber = t3.customerNumber
),
running_total_sales_cte AS (
    SELECT *,
           LEAD(orderDate) OVER (PARTITION BY customerNumber ORDER BY orderDate) AS next_order_date
    FROM (
        SELECT orderDate,
               orderNumber,
               customerNumber,
               customerName,
               creditLimit,
               SUM(sales_value) AS sales_value
        FROM cte_sales
        GROUP BY orderDate,
                 orderNumber,
                 customerNumber,
                 customerName,
                 creditLimit
    ) subquery
),
payments_cte AS (
    SELECT *
    FROM payments
),
main_cte AS (
    SELECT t1.*,
           SUM(sales_value) OVER (PARTITION BY t1.customerNumber ORDER BY orderDate) AS running_total_sales,
           SUM(amount) OVER (PARTITION BY t1.customerNumber ORDER BY orderDate) AS running_total_payments
    FROM running_total_sales_cte t1
    LEFT JOIN payments_cte t2
      ON t1.customerNumber = t2.customerNumber
     AND t2.paymentDate BETWEEN t1.orderDate AND CASE
                                                     WHEN t1.next_order_date IS NULL THEN CURRENT_DATE
                                                     ELSE t1.next_order_date
                                                 END
    ORDER BY t1.customerNumber, orderDate
)
SELECT *,
       running_total_sales - running_total_payments AS money_owed
FROM main_cte;


-- Calculate running total sales, running total payments, estimated balance owed (money_owed), and remaining credit limit buffer (difference)
WITH cte_sales AS (
    SELECT t1.orderDate,
           t1.customerNumber,
           t1.orderNumber,
           t3.customerName,
           t2.productCode,
           t3.creditLimit,
           t2.quantityOrdered * t2.priceEach AS sales_value
    FROM orders t1
    INNER JOIN orderdetails t2
      ON t1.orderNumber = t2.orderNumber
    INNER JOIN customers t3
      ON t1.customerNumber = t3.customerNumber
),
running_total_sales_cte AS (
    SELECT *,
           LEAD(orderDate) OVER (PARTITION BY customerNumber ORDER BY orderDate) AS next_order_date
    FROM (
        SELECT orderDate,
               orderNumber,
               customerNumber,
               customerName,
               creditLimit,
               SUM(sales_value) AS sales_value
        FROM cte_sales
        GROUP BY orderDate,
                 orderNumber,
                 customerNumber,
                 customerName,
                 creditLimit
    ) subquery
),
payments_cte AS (
    SELECT *
    FROM payments
),
main_cte AS (
    SELECT t1.*,
           SUM(sales_value) OVER (PARTITION BY t1.customerNumber ORDER BY orderDate) AS running_total_sales,
           SUM(amount) OVER (PARTITION BY t1.customerNumber ORDER BY orderDate) AS running_total_payments
    FROM running_total_sales_cte t1
    LEFT JOIN payments_cte t2
      ON t1.customerNumber = t2.customerNumber
     AND t2.paymentDate BETWEEN t1.orderDate AND CASE
                                                     WHEN t1.next_order_date IS NULL THEN CURRENT_DATE
                                                     ELSE t1.next_order_date
                                                 END
    ORDER BY t1.customerNumber, orderDate
)
SELECT *,
       running_total_sales - running_total_payments AS money_owed,
       creditLimit - (running_total_sales - running_total_payments) AS difference
FROM main_cte;


-- Create a view for Power BI sales and cost of sales analysis across orders, products, customers, and offices
CREATE OR REPLACE VIEW classicmodels.sales_data_for_power_bi AS
SELECT ord.orderDate,
       ord.orderNumber,
       p.productName,
       p.productLine,
       c.customerName,
       c.city AS customer_city,
       c.country AS customer_country,
       o.city AS office_city,
       o.country AS office_country,
       p.buyPrice,
       od.priceEach,
       od.quantityOrdered,
       SUM(od.quantityOrdered) * SUM(od.priceEach) AS sales_value,
       SUM(p.buyPrice) * SUM(od.quantityOrdered) AS cost_of_sales
FROM classicmodels.orders ord
LEFT JOIN classicmodels.orderdetails od
  ON ord.orderNumber = od.orderNumber
LEFT JOIN classicmodels.customers c
  ON ord.customerNumber = c.customerNumber
LEFT JOIN classicmodels.products p
  ON od.productCode = p.productCode
LEFT JOIN classicmodels.employees e
  ON c.salesRepEmployeeNumber = e.employeeNumber
LEFT JOIN classicmodels.offices o
  ON e.officeCode = o.officeCode
GROUP BY ord.orderDate,
         ord.orderNumber,
         p.productName,
         p.productLine,
         c.customerName,
         c.city,
         c.country,
         o.city,
         o.country,
         p.buyPrice,
         od.priceEach,
         od.quantityOrdered;


-- Total sales value by order, customer, and credit limit tier using a CTE and CASE WHEN
WITH sales AS (
    SELECT o.orderNumber,
           (od.quantityOrdered * od.priceEach) AS sales_value,
           c.customerNumber,
           c.creditLimit
    FROM orderdetails od
    JOIN orders o
      ON o.orderNumber = od.orderNumber
    JOIN customers c
      ON c.customerNumber = o.customerNumber
)
SELECT orderNumber,
       customerNumber,
       CASE
           WHEN creditLimit < 75000 THEN 'a: less than $75k'
           WHEN creditLimit BETWEEN 75000 AND 100000 THEN 'b: $75k to $100k'
           WHEN creditLimit BETWEEN 100000 AND 150000 THEN 'c: $100k to $150k'
           WHEN creditLimit > 150000 THEN 'd: over 150k'
           ELSE 'Other'
       END AS creditlimit_group,
       SUM(sales_value) AS sales_value
FROM sales
GROUP BY orderNumber, customerNumber, creditlimit_group;


-- Purchase sequence number (ROW_NUMBER), previous order value (LAG), and order-over-order value change per customer
WITH main_cte AS (
    SELECT orderNumber,
           orderDate,
           customerNumber,
           SUM(sales_value) AS sales_value
    FROM (
        SELECT t1.orderNumber,
               t1.orderDate,
               t1.customerNumber,
               t2.productCode,
               t2.quantityOrdered * t2.priceEach AS sales_value
        FROM orders t1
        INNER JOIN orderdetails t2
          ON t1.orderNumber = t2.orderNumber
    ) main
    GROUP BY orderNumber, orderDate, customerNumber
),
sales_query AS (
    SELECT t1.*,
           t2.customerName,
           ROW_NUMBER() OVER (PARTITION BY t2.customerName ORDER BY t1.orderDate) AS purchase_number,
           LAG(t1.sales_value) OVER (PARTITION BY t2.customerName ORDER BY t1.orderDate) AS prev_sales_value
    FROM main_cte t1
    INNER JOIN customers t2
      ON t1.customerNumber = t2.customerNumber
)
SELECT *,
       sales_value - prev_sales_value AS purchase_value_change
FROM sales_query
WHERE prev_sales_value IS NOT NULL;


-- Orders and product lines (product_one) checking for another distinct productLine in the same order (CTE + self LEFT JOIN)
WITH prod_sales AS (
    SELECT orderNumber, od.productCode, productLine
    FROM orderdetails od
    JOIN products p
      ON p.productCode = od.productCode
)
SELECT DISTINCT t1.orderNumber, t1.productLine AS product_one
FROM prod_sales t1
LEFT JOIN prod_sales t2
  ON t1.orderNumber = t2.orderNumber
 AND t1.productLine <> t2.productLine;


-- Pairs of product lines (product_one, product_two) appearing in the same order (CTE + self LEFT JOIN)
WITH prod_sales AS (
    SELECT orderNumber, od.productCode, productLine
    FROM orderdetails od
    JOIN products p
      ON p.productCode = od.productCode
)
SELECT DISTINCT t1.orderNumber,
                t1.productLine AS product_one,
                t2.productLine AS product_two
FROM prod_sales t1
LEFT JOIN prod_sales t2
  ON t1.orderNumber = t2.orderNumber
 AND t1.productLine <> t2.productLine;