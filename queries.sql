-- 1 Customer
CREATE TABLE Customers (
  Customers_ID INT PRIMARY KEY,
  Name VARCHAR(50),
  Email VARCHAR(100),
  Address VARCHAR(200)
);

INSERT INTO Customers
(Customers_ID, Name, Email, Address)
VALUES
(101, 'Alice', 'Alice@gmail.com', 'Ahmedabad'),
(102, 'David', 'david@gmail.com', 'Vadodara'),
(103, 'Avik', 'avik@gmail.com', 'Surat'),
(104, 'Priya', 'priya@gmail.com', 'Rajkot'),
(105, 'Rahul', 'rahul@gmail.com', 'Mumbai');

SELECT * FROM Customers;

UPDATE Customers
SET Address = 'Gandhinagar'
WHERE Customers_ID = 105;

SELECT * FROM Customers;

SELECT *
FROM Customers
WHERE Customers_ID = 101;

SELECT * FROM Customers;

DELETE FROM Customers
WHERE Customers_ID = 105; 

SELECT * FROM Customers;

SELECT *
FROM Customers
WHERE Name = 'Alice';

-- 2 ORDER
CREATE TABLE Orders (
  Orders_ID INT PRIMARY KEY,
  Customers_ID INT,
  OrderDate DATE,
  TotalAmount DECIMAL(10 ,2)
);

INSERT INTO Orders
(Orders_ID, Customers_ID, OrderDate, TotalAmount)
VALUES
(1, 101, '2026-02-15', 45000),
(2, 102, '2026-03-10', 29000),
(3, 103, '2026-05-25', 35000),
(4, 104, '2026-08-11', 22000),
(5, 105, '2026-09-20', 60000);

SELECT * FROM Orders;

UPDATE Orders 
SET TotalAmount = 50000
WHERE Orders_ID = 1;

SELECT * FROM Orders;

DELETE FROM Orders
WHERE Orders_ID = 3;

SELECT * FROM Orders;

SELECT *
FROM Orders
WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
AND OrderDate <= CURDATE();

SELECT * FROM Orders;

SELECT
    MAX(TotalAmount) AS Highest_OrderAmount,
    MIN(TotalAmount) AS Lowest_OrderAmount,
    AVG(TotalAmount) AS Average_OrderAmount
FROM Orders;

-- 3 Products
CREATE TABLE Products (
  Product_ID INT PRIMARY KEY,
  Product_Name VARCHAR(50),
  Price INT,
  Stock INT
);

INSERT INTO Products
(Product_ID, Product_Name, Price, Stock)
VALUES
(1, 'Laptop', 50000, 10),
(2, 'Mouse', 500, 50),
(3, 'Keyboard', 1000, 25),
(4, 'Headphone', 2000, 50),
(5, 'Smartphone', 25000, 0);

SELECT * FROM Products;

UPDATE Products
SET Price = 2000
WHERE Product_ID = 2;

SELECT * FROM Products;

DELETE FROM Products
WHERE Product_ID = 5;

SELECT * FROM Products;

SELECT Price
FROM Products
WHERE Price BETWEEN 500 AND 2000;

SELECT 
      MAX(Price) AS Highest_Product,
      MIN(Price) AS Lowest_Product
FROM Products;

-- 4 OrderDetail
CREATE TABLE OrderDetails(
  OrderDetail_ID INT PRIMARY KEY,
  Order_ID INT,
  Product_ID INT,
  Quantity INT,
  SubTotal DECIMAL(10, 2)
);

INSERT INTO OrderDetails
(OrderDetail_ID, Order_ID, Product_ID, Quantity, SubTotal)
VALUES
(101, 201, 1, 3, 1500.00),
(102, 202, 2, 2, 2000.00),    
(103, 203, 3, 5, 2500.00),
(104, 204, 4, 1, 500.00),
(105, 205, 5, 4, 4000.00);

SELECT * FROM OrderDetails;

SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;

SELECT *
FROM OrderDetails
ORDER BY SubTotal DESC
LIMIT 3;

SELECT COUNT(SubTotal) AS Total_Count
FROM OrderDetails;
