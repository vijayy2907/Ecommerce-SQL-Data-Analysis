-- E-COMMERCE DATA ANALYSIS PROJECT
-- SQL for Data Analysis

-- 1. VIEW ALL CUSTOMERS
SELECT * FROM Customers;

-- 2. VIEW ALL PRODUCTS
SELECT * FROM Products;

-- 3. VIEW ALL ORDERS
SELECT * FROM Orders;

-- 4. VIEW ALL ORDER ITEMS
SELECT * FROM Order_Items;
-- 5. WHERE CONDITION
-- Display orders above Rs. 10000

SELECT *
FROM Orders
WHERE total_amount > 10000;


-- 6. ORDER BY
-- Display products from highest price to lowest price

SELECT *
FROM Products
ORDER BY price DESC;


-- 7. GROUP BY
-- Count products in each category

SELECT category, COUNT(*) AS total_products
FROM Products
GROUP BY category;


-- 8. TOTAL REVENUE

SELECT SUM(total_amount) AS total_revenue
FROM Orders;


-- 9. AVERAGE ORDER VALUE

SELECT AVG(total_amount) AS average_order_value
FROM Orders;


-- 10. MAXIMUM ORDER AMOUNT

SELECT MAX(total_amount) AS highest_order
FROM Orders;


-- 11. MINIMUM ORDER AMOUNT

SELECT MIN(total_amount) AS lowest_order
FROM Orders;
-- 12. INNER JOIN
-- Display customers who have placed orders

SELECT Customers.customer_name,
       Orders.order_id,
       Orders.total_amount
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;


-- 13. LEFT JOIN
-- Display all customers and their orders

SELECT Customers.customer_name,
       Orders.order_id,
       Orders.total_amount
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id;


-- 14. RIGHT JOIN
-- Display all orders with customer details

SELECT Customers.customer_name,
       Orders.order_id,
       Orders.total_amount
FROM Customers
RIGHT JOIN Orders
ON Customers.customer_id = Orders.customer_id;
-- 15. SUBQUERY
-- Find products whose price is above average price

SELECT product_name, price
FROM Products
WHERE price > (
    SELECT AVG(price)
    FROM Products
);


-- 16. CUSTOMERS WHO SPENT MORE THAN 20000

SELECT customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
    GROUP BY customer_id
    HAVING SUM(total_amount) > 20000
);


-- 17. FIND HIGHEST VALUE ORDERS

SELECT *
FROM Orders
WHERE total_amount = (
    SELECT MAX(total_amount)
    FROM Orders
);
-- 18. CREATE VIEW

CREATE VIEW IF NOT EXISTS Customer_Order_View AS
SELECT Customers.customer_name,
       Orders.order_id,
       Orders.total_amount
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;


-- 19. DISPLAY VIEW

SELECT * FROM Customer_Order_View;


-- 20. CREATE INDEX

CREATE INDEX IF NOT EXISTS idx_customer_id
ON Orders(customer_id);

CREATE INDEX IF NOT EXISTS idx_order_date
ON Orders(order_date);


-- 21. QUERY OPTIMIZATION

EXPLAIN QUERY PLAN
SELECT *
FROM Orders
WHERE customer_id = 1;


-- 22. AVERAGE REVENUE PER USER (ARPU)

SELECT AVG(customer_revenue) AS average_revenue_per_user
FROM (
    SELECT customer_id,
           SUM(total_amount) AS customer_revenue
    FROM Orders
    GROUP BY customer_id
);