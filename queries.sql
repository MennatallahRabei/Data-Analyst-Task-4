-- 1. Create Tables and Insert Data
CREATE TABLE Customers (CustomerID INT PRIMARY KEY, Name VARCHAR(50));
CREATE TABLE Orders (OrderID INT PRIMARY KEY, CustomerID INT, Amount DECIMAL(10,2));

INSERT INTO Customers VALUES (1, 'Ahmed'), (2, 'Sara'), (3, 'Omar'), (4, 'Mona');
INSERT INTO Orders VALUES (101, 1, 250.00), (102, 1, 150.00), (103, 2, 450.00), (104, 3, 50.00);

-- 2. Basic Queries & Aggregation
SELECT CustomerID, SUM(Amount) AS Total_Spent
FROM Orders
WHERE Amount > 100
GROUP BY CustomerID
ORDER BY Total_Spent DESC;

-- 3. Joins
SELECT Customers.Name, Orders.OrderID, Orders.Amount
FROM Customers
INNER JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

-- 4. Subqueries
SELECT Name 
FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders WHERE Amount > 300);

-- 5. Views
CREATE VIEW HighValueCustomers AS
SELECT CustomerID, SUM(Amount) AS Total_Spent 
FROM Orders 
GROUP BY CustomerID 
HAVING SUM(Amount) > 300;

SELECT * FROM HighValueCustomers;

-- 6. Indexes
CREATE INDEX idx_customer_id ON Orders(CustomerID);
