Data Analyst Internship - Task 4: SQL for Data Analysis

 Objective
Use SQL queries to extract and analyze data from a database.

 Dataset
A simple, custom E-commerce database was created with two tables: `Customers` and `Orders`.

 SQL Queries Implemented
All queries cover the requirements listed in the task description. The raw SQL commands are available in the `queries.sql` file. Screenshots of the outputs are included in this repository.

1. Basic Queries & Aggregation:** Used `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`, and `SUM()`.
2. Joins:** Used `INNER JOIN` to combine customer names with their orders.
3. Subqueries:** Used a subquery to find names of customers with high-value single orders.
4. Views:** Created a view `HighValueCustomers` using `HAVING`.
5. Indexes:** Optimized query performance by creating an index on `CustomerID` in the `Orders` table.


 Interview Questions & Answers

1. What is the difference between WHERE and HAVING?**
 `WHERE` is used to filter rows *before* any grouping (aggregation) occurs.
`HAVING` is used to filter the grouped results *after* an aggregation function has been applied.

2. What are the different types of joins?**
INNER JOIN:** Returns records that have matching values in both tables.
LEFT (OUTER) JOIN:** Returns all records from the left table, and the matched records from the right table.
RIGHT (OUTER) JOIN:** Returns all records from the right table, and the matched records from the left table.
FULL (OUTER) JOIN:** Returns all records when there is a match in either the left or right table.

3. How do you calculate average revenue per user in SQL?**
Using the `AVG()` function combined with a `GROUP BY` clause. For example: `SELECT UserID, AVG(Revenue) FROM Sales GROUP BY UserID;`

4. What are subqueries?**
A subquery (or inner query) is a query nested inside another query (like `SELECT`, `INSERT`, `UPDATE`, or `DELETE`). It is used to return data that will be used in the main query as a condition to further restrict the data to be retrieved.

5. How do you optimize a SQL query?**
 Use **Indexes** on frequently searched columns.
 Avoid using `SELECT *` and instead specify only the columns you need.
 Filter data as early as possible using the `WHERE` clause.
 Avoid using subqueries when a `JOIN` would be more efficient.

6. What is a view in SQL?**
A View is a virtual table based on the result-set of a SQL statement. It contains rows and columns, just like a real table, but it does not store the data itself; it simply saves the query logic.

7. How would you handle null values in SQL?**
Using the `IS NULL` or `IS NOT NULL` operators in a `WHERE` clause to filter them out.
Using functions like `COALESCE()` or `IFNULL()` to replace NULL values with a default value (e.g., changing NULL to 0).
