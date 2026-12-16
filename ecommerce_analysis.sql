-- E-COMMERCE DATA ANALYSIS PROJECT
-- SQL Analysis Queries
-- Tables: Customers, Products, Orders, OrderDetails

-- 1. VIEW ALL CUSTOMERS
SELECT * FROM Customers;

-- 2. VIEW ALL PRODUCTS
SELECT * FROM Products;

-- 3. VIEW ALL ORDERS
SELECT * FROM Orders;

-- 4. VIEW ALL ORDER DETAILS
SELECT * FROM OrderDetails;

-- 5. WHERE CONDITION: Orders above Rs. 10,000
SELECT
    o.OrderID,
    SUM(p.Price * od.Quantity) AS OrderAmount
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY o.OrderID
HAVING OrderAmount > 10000;

-- 6. ORDER BY: Products from highest to lowest price
SELECT *
FROM Products
ORDER BY Price DESC;

-- 7. GROUP BY: Number of customers in each city
SELECT City, COUNT(*) AS CustomerCount
FROM Customers
GROUP BY City;

-- 8. SUM: Total Revenue
SELECT SUM(p.Price * od.Quantity) AS TotalRevenue
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID;

-- 9. AVG: Average Order Value
SELECT AVG(OrderAmount) AS AverageOrderValue
FROM (
    SELECT o.OrderID,
           SUM(p.Price * od.Quantity) AS OrderAmount
    FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p ON od.ProductID = p.ProductID
    GROUP BY o.OrderID
);

-- 10. MAX: Highest Order Value
SELECT MAX(OrderAmount) AS HighestOrderValue
FROM (
    SELECT SUM(p.Price * od.Quantity) AS OrderAmount
    FROM OrderDetails od
    JOIN Products p ON od.ProductID = p.ProductID
    GROUP BY od.OrderID
);

-- 11. MIN: Lowest Order Value
SELECT MIN(OrderAmount) AS LowestOrderValue
FROM (
    SELECT SUM(p.Price * od.Quantity) AS OrderAmount
    FROM OrderDetails od
    JOIN Products p ON od.ProductID = p.ProductID
    GROUP BY od.OrderID
);

-- 12. INNER JOIN: Customers and Orders
SELECT c.CustomerName, o.OrderID, o.OrderDate
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- 13. LEFT JOIN: All customers and their orders
SELECT c.CustomerName, o.OrderID
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- 14. RIGHT JOIN equivalent using LEFT JOIN
SELECT c.CustomerName, o.OrderID
FROM Orders o
LEFT JOIN Customers c
ON o.CustomerID = c.CustomerID;

-- 15. SUBQUERY: Products above average price
SELECT ProductName, Price
FROM Products
WHERE Price > (SELECT AVG(Price) FROM Products);

-- 16. CUSTOMER SPENDING ANALYSIS
SELECT
    c.CustomerName,
    SUM(p.Price * od.Quantity) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.CustomerName
HAVING TotalSpent > 20000;

-- 17. HIGHEST VALUE ORDERS
SELECT
    o.OrderID,
    SUM(p.Price * od.Quantity) AS OrderAmount
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY o.OrderID
ORDER BY OrderAmount DESC;

-- 18. CREATE VIEW: Customer Order Summary
CREATE VIEW IF NOT EXISTS Customer_Order_View AS
SELECT
    c.CustomerName,
    o.OrderID,
    o.OrderDate,
    SUM(p.Price * od.Quantity) AS OrderAmount
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.CustomerName, o.OrderID, o.OrderDate;

-- 19. DISPLAY THE VIEW
SELECT * FROM Customer_Order_View;

-- 20. CREATE INDEXES
CREATE INDEX IF NOT EXISTS idx_orders_customer
ON Orders(CustomerID);

CREATE INDEX IF NOT EXISTS idx_orderdetails_order
ON OrderDetails(OrderID);

-- 21. QUERY PERFORMANCE ANALYSIS
EXPLAIN QUERY PLAN
SELECT *
FROM Orders
WHERE CustomerID = 1;

-- 22. AVERAGE REVENUE PER USER (ARPU)
SELECT
    SUM(p.Price * od.Quantity) * 1.0 /
    COUNT(DISTINCT o.CustomerID) AS ARPU
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID;
