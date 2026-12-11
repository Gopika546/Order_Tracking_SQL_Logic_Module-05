
-- STEP 1: Create Database

CREATE DATABASE CustomerOrderDB;

GO

USE CustomerOrderDB;

GO

-- STEP 2: Create Customers Table

CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

GO

-- STEP 3: Create Orders Table

CREATE TABLE Orders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);

GO

-- STEP 4: Insert Customers

INSERT INTO Customers
VALUES
(1, 'Arjun', 'Salem'),
(2, 'Priya', 'Erode'),
(3, 'Karthik', 'Salem'),
(4, 'Divya', 'Rasipuram');

GO

-- STEP 5: Insert Orders

INSERT INTO Orders
VALUES
(101, 1, '2026-11-10', 2500.00),
(102, 1, '2026-11-15', 1200.00),
(103, 2, '2026-11-18', 4500.00),
(104, 4, '2026-12-01', 800.00);

GO

-- TASK 1: INNER JOIN

SELECT
    O.OrderID,
    C.CustomerName,
    C.City,
    O.Amount
FROM Orders O
INNER JOIN Customers C
ON O.CustomerID = C.CustomerID;

GO

-- TASK 2: LEFT JOIN

SELECT
    C.CustomerID,
    C.CustomerName,
    C.City
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;

GO

-- TASK 3: CUSTOMER SPENDING SUMMARY

SELECT
    C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders,
    ISNULL(SUM(O.Amount), 0) AS TotalAmountSpent
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY
    C.CustomerID,
    C.CustomerName;

GO
