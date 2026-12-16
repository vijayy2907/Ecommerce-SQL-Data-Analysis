CREATE TABLE Customers (
    CustomerID INTEGER PRIMARY KEY,
    CustomerName TEXT,
    Email TEXT,
    City TEXT
);

INSERT INTO Customers VALUES
(1, 'Arun', 'arun@gmail.com', 'Chennai'),
(2, 'Priya', 'priya@gmail.com', 'Coimbatore'),
(3, 'Karthik', 'karthik@gmail.com', 'Madurai'),
(4, 'Divya', 'divya@gmail.com', 'Salem'),
(5, 'Rahul', 'rahul@gmail.com', 'Trichy'),
(6, 'Sneha', 'sneha@gmail.com', 'Chennai'),
(7, 'Vijay', 'vijay@gmail.com', 'Erode'),
(8, 'Anitha', 'anitha@gmail.com', 'Madurai'),
(9, 'Suresh', 'suresh@gmail.com', 'Chennai'),
(10, 'Meena', 'meena@gmail.com', 'Coimbatore');


-- 2. PRODUCTS TABLE

CREATE TABLE Products (
    ProductID INTEGER PRIMARY KEY,
    ProductName TEXT,
    Category TEXT,
    Price REAL
);

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 45000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Headphones', 'Accessories', 1500),
(104, 'Keyboard', 'Accessories', 1200),
(105, 'Smart Watch', 'Electronics', 3500),
(106, 'Mouse', 'Accessories', 800),
(107, 'Tablet', 'Electronics', 18000),
(108, 'Monitor', 'Electronics', 12000),
(109, 'USB Cable', 'Accessories', 300),
(110, 'Speaker', 'Electronics', 2500);


-- 3. ORDERS TABLE

CREATE TABLE Orders (
    OrderID INTEGER PRIMARY KEY,
    CustomerID INTEGER,
    OrderDate TEXT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders VALUES
(1001, 1, '2026-01-10'),
(1002, 2, '2026-01-11'),
(1003, 3, '2026-01-12'),
(1004, 4, '2026-01-13'),
(1005, 5, '2026-01-14'),
(1006, 1, '2026-01-15'),
(1007, 6, '2026-01-16'),
(1008, 7, '2026-01-17'),
(1009, 8, '2026-01-18'),
(1010, 9, '2026-01-19'),
(1011, 10, '2026-01-20'),
(1012, 2, '2026-01-21');


-- 4. ORDER DETAILS TABLE

CREATE TABLE OrderDetails (
    OrderDetailID INTEGER PRIMARY KEY,
    OrderID INTEGER,
    ProductID INTEGER,
    Quantity INTEGER,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO OrderDetails VALUES
(1, 1001, 101, 1),
(2, 1001, 103, 2),
(3, 1002, 102, 1),
(4, 1002, 106, 2),
(5, 1003, 104, 2),
(6, 1004, 105, 1),
(7, 1005, 107, 1),
(8, 1006, 108, 2),
(9, 1007, 103, 3),
(10, 1008, 110, 1),
(11, 1009, 109, 4),
(12, 1010, 101, 1),
(13, 1011, 102, 2),
(14, 1012, 105, 2),
(15, 1012, 106, 1);
