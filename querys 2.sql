CREATE DATABASE DataTransformer;
USE DataTransformer;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

INSERT INTO Customers VALUES
(1,'John','Doe','john.doe@email.com','2022-03-15'),
(2,'Jane','Smith','jane.smith@email.com','2021-11-02');

INSERT INTO Orders VALUES
(101,1,'2023-07-01',150.50),
(102,2,'2023-07-03',200.75);

INSERT INTO Employees VALUES
(1,'Mark','Johnson','Sales','2020-01-15',50000),
(2,'Susan','Lee','HR','2021-03-20',55000);

SELECT o.OrderID,o.TotalAmount,c.FirstName,c.LastName
FROM Orders o
INNER JOIN Customers c ON o.CustomerID=c.CustomerID;

SELECT c.*,o.OrderID,o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID=o.CustomerID;

SELECT o.*,c.FirstName,c.LastName
FROM Orders o
RIGHT JOIN Customers c ON o.CustomerID=c.CustomerID;

SELECT c.*,o.OrderID,o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID=o.CustomerID
UNION
SELECT c.*,o.OrderID,o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID=o.CustomerID;

SELECT c.*,o.TotalAmount
FROM Customers c
JOIN Orders o ON c.CustomerID=o.CustomerID
WHERE o.TotalAmount>(SELECT AVG(TotalAmount) FROM Orders);

SELECT *
FROM Employees
WHERE Salary>(SELECT AVG(Salary) FROM Employees);

SELECT OrderID,YEAR(OrderDate),MONTH(OrderDate)
FROM Orders;

SELECT OrderID, DATEDIFF(CURDATE(),OrderDate)
FROM Orders;

SELECT OrderID, DATE_FORMAT(OrderDate,'%d-%b-%Y')
FROM Orders;

SELECT CONCAT(FirstName,' ',LastName)
FROM Customers;

SELECT REPLACE(FirstName,'John','Jonathan')
FROM Customers;

SELECT UPPER(FirstName),LOWER(LastName)
FROM Customers;

SELECT TRIM(Email)
FROM Customers;

SELECT OrderID,TotalAmount,
       SUM(TotalAmount) OVER(ORDER BY OrderID)
FROM Orders;

SELECT OrderID,TotalAmount,
       RANK() OVER(ORDER BY TotalAmount DESC)
FROM Orders;

SELECT OrderID,TotalAmount,
       CASE
         WHEN TotalAmount>1000 THEN '10% Off'
         WHEN TotalAmount>500 THEN '5% Off'
         ELSE 'No Discount'
       END
FROM Orders;

SELECT EmployeeID,FirstName,Salary,
       CASE
         WHEN Salary>70000 THEN 'High'
         WHEN Salary BETWEEN 40000 AND 70000 THEN 'Medium'
         ELSE 'Low'
       END
FROM Employees;
