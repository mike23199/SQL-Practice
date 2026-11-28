# SQL Practice

A collection of SQL exercises and queries developed while learning and practicing SQL using three sample databases: **World, ClassicModels, and Sakila**.

The repository documents my progress from fundamental SQL operations to more advanced querying techniques, with a focus on data retrieval, manipulation, aggregation, and analysis.

## 📂 Repository Structure

The repository is organized by database, with SQL files grouped by topic and difficulty.

```text
SQL-Practice/
│ 
├── README.md
│
├── world/
│   ├── 01_Basics.sql
│   ├── 02_Filtering_and_sorting.sql
│   ├── 03_Aggregations.sql
│   ├── 04_Joins.sql
│   └── 05_Subqueries_and_set_operations.sql
│
├── classicmodels/
│   ├── 01_Basics.sql
│   ├── 02_Filtering_functions_and_calculations.sql
│   ├── 03_Aggregations.sql
│   ├── 04_Joins.sql
│   ├── 05_Subqueries_and_set_operations.sql
│   ├── 06_CTEs_window_functions_and_views.sql
│
└── sakila/
    ├── 01_Basics.sql
    ├── 02_Filtering.sql
    ├── 03_Aggregations.sql
    └── 04_Joins.sql
```

## 🗄️ Databases

### 1. World
A database containing information about countries, cities, and languages.

Main topics:
- SELECT, WHERE, DISTINCT and ORDER BY
- Filtering with IN, BETWEEN and LIKE
- Aggregate functions
- GROUP BY and HAVING
- JOIN operations
- Subqueries and UNION
- REGEXP and WITH ROLLUP

### 2. ClassicModels
A sample business database containing customers, employees, offices, orders, products, and payments.

Main topics:
- Basic queries and filtering
- Aggregate functions and grouping
- INNER JOIN and LEFT JOIN
- Subqueries and UNION
- CASE statements and date functions
- Common Table Expressions (CTEs)
- Window functions (SUM OVER, LEAD)
- Running totals
- Sales, payments, and customer balance calculations
- Creating SQL views for reporting and Power BI

### 3. Sakila
A sample database representing a DVD rental business, with information about films, actors, customers, rentals, and payments.

Main topics:
- Data retrieval and filtering
- Multiple JOIN operations
- LEFT JOIN
- Aggregate functions and GROUP BY
- Customer payment analysis
- Rental and film analysis

## 🛠️ Tools & Technologies

- **MySQL** – SQL query development and execution
- **MySQL Workbench** – Database management and query execution

## 🎯 Purpose

The purpose of this repository is to strengthen my SQL skills through practical exercises using relational databases.

The exercises cover both fundamental concepts and more advanced techniques, including queries that explore business-related questions such as sales performance, customer payments, and outstanding balances.

This is a personal learning and practice repository, continuously updated as I develop my SQL and data analysis skills.

## 🚀 Getting Started

1. Install MySQL and MySQL Workbench.
2. Download and import the corresponding sample database.
3. Open the SQL files in MySQL Workbench.
4. Select the appropriate database and execute the queries.

**Note:** The sample databases must be imported separately before running the queries.

---

*This repository is part of my ongoing learning journey in SQL and Data Analytics.*
