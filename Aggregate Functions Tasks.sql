CREATE DATABASE AGGREGATION
USE AGGREGATION

--Task 1: Basic Aggregate Functions 
CREATE TABLE Employees(
EmployeeID INT PRIMARY KEY, 
Name VARCHAR(50), 
DepartmentID INT, 
Salary INT
)

INSERT INTO Employees(EmployeeID, Name, DepartmentID, Salary)
VALUES(1, 'Ahmed', 101, 5000),
	(2, 'Sara', 102, 6500),
	(3, 'Ali', 101, 7000)

SELECT SUM(Salary) AS TotalSalary, AVG(Salary) AS AverageOfSalary, MAX(Salary) AS MaximumSalary, MIN(Salary) AS MinimumSalary, COUNT(EmployeeID) AS EmployeeCount
FROM Employees

-- Task 2: GROUP BY with Departments
SELECT SUM(Salary) AS TotalSalary,AVG(Salary) AS AverageOfSalary, COUNT(EmployeeID) AS EmployeeCount
FROM Employees
GROUP BY DepartmentID
ORDER BY DepartmentID

-- Task 3: HAVING Clause Filtering
SELECT SUM(Salary) AS TotalSalary,AVG(Salary) AS AverageOfSalary, COUNT(EmployeeID) AS EmployeeCount
FROM Employees
GROUP BY DepartmentID
HAVING SUM(Salary) > 10000 AND AVG(Salary) > 5000 AND COUNT(EmployeeID) > 5
ORDER BY DepartmentID

-- Task 4: Orders Analysis 
CREATE TABLE Orders(
OrderID INT, 
CustomerID INT,
Amount INT
)

INSERT INTO Orders(OrderID, CustomerID, Amount)
VALUES(1, 101, 250.75),
	(2, 102, 500.00),
	(3, 103, 120.50)

SELECT SUM(Amount) AS TotalRevenue, AVG(Amount) AS AverageOfAmount, COUNT(OrderID) AS OrderCount, MAX(Amount) AS MaximumAmount, MIN(Amount) AS MinimumAmount, COUNT(Amount) AS TotalAmount
FROM Orders
GROUP BY CustomerID

-- Task 5: Customers Order Summary
CREATE TABLE Customers(
CustomerID INT PRIMARY KEY, 
CustomerName VARCHAR(50)
) 

CREATE TABLE Orders1(
OrderID INT PRIMARY KEY, 
CustomerID INT, 
Amount INT,
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
)

INSERT INTO Customers(CustomerID, CustomerName)
VALUES(1, 'Ahmed'),
	(2, 'Sara'),
	(3, 'Ali'),
	(4, 'Mona'),
	(5, 'Khalid')

INSERT INTO Orders1(OrderID, CustomerID, Amount)
VALUES(101, 1, 250.00),
	(102, 2, 500.00),
	(103, 3, 120.50),
	(104, 4, 300.75),
	(105, 5, 450.00)

SELECT C.CustomerID, CustomerName, COUNT(O.OrderID) AS OrderCount
FROM Customers C LEFT OUTER JOIN Orders1 O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID,CustomerName

SELECT C.CustomerID, CustomerName,COUNT(Amount) AS AmountCount,SUM(Amount) AS ToatalSpent
FROM Customers C LEFT OUTER JOIN Orders1 O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, CustomerName

SELECT C.CustomerID, CustomerName, SUM(Amount) AS ToatalSpent
FROM Customers C LEFT OUTER JOIN Orders1 O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, CustomerName
HAVING  SUM(Amount)> 1000

SELECT C.CustomerID, CustomerName
FROM Customers C LEFT OUTER JOIN Orders1 O
ON C.CustomerID = O.CustomerID
WHERE OrderID IS NULL
GROUP BY C.CustomerID,CustomerName

-- Task 6: Sales Performance 
CREATE TABLE Sales(
SaleID INT PRIMARY KEY, 
ProductID INT, 
Quantity INT, 
Price INT
) 

INSERT INTO Sales(SaleID, ProductID, Quantity, Price)
VALUES(1, 101, 2, 50.00),
	(2, 102, 5, 30.50),
	(3, 103, 1, 120.00),
	(4, 104, 3, 75.25),
	(5, 105, 4, 40.00)

SELECT SUM(Quantity * Price) AS Revenue, SUM(Quantity) AS TotalQuantity, AVG(Price) AS PriceAverage, MAX(Quantity) AS BestSellingProduct
FROM Sales

-- Task 7: Mixed Aggregation Challenge
CREATE TABLE OrderDetails(
OrderID INT PRIMARY KEY, 
ProductID INT, 
Quantity INT,
FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
) 

CREATE TABLE Products(
ProductID INT PRIMARY KEY, 
ProductName VARCHAR(50)
)

INSERT INTO OrderDetails(OrderID, ProductID, Quantity)
VALUES(1, 101, 2),
	(2, 102, 5),
	(3, 103, 1),
	(4, 104, 3),
	(5, 105, 4)

INSERT INTO Products(ProductID, ProductName)
VALUES(101, 'Laptop'),
	(102, 'Mouse'),
	(103, 'Keyboard'),
	(104, 'Monitor'),
	(105, 'Printer')

SELECT SUM(Quantity) AS TotalQuantity, ProductName
FROM OrderDetails O, Products p
WHERE O.ProductID=P.ProductID
GROUP BY ProductName

SELECT ProductName, SUM(Quantity) AS TotalQuantity
FROM Products p,OrderDetails O
WHERE P.ProductID=O.ProductID
GROUP BY ProductName
HAVING SUM(Quantity) > 50

SELECT COUNT(OrderID) AS OrdersCounts,ProductName
FROM OrderDetails O,Products P
WHERE P.ProductID=O.ProductID
GROUP BY ProductName

SELECT ProductName, SUM(Quantity) AS TotalQuantity
FROM Products P,OrderDetails O
WHERE P.ProductID=O.ProductID
GROUP BY ProductName
ORDER BY SUM(Quantity) DESC

-- Task 8: Department Salary Statistics
CREATE TABLE Employees1(
EmployeeID INT PRIMARY KEY, 
Name VARCHAR(50), 
DepartmentID INT, 
Salary INT
) 

INSERT INTO Employees1(EmployeeID, Name, DepartmentID, Salary)
VALUES(1, 'Ahmed', 101, 5000),
	(2, 'Sara', 102, 6500),
	(3, 'Ali', 101, 7000),
	(4, 'Mona', 103, 4500),
	(5, 'Khalid', 102, 8000)

SELECT MAX(Salary) AS MaximumSalary, MIN(Salary) AS MinimumSalary, AVG(Salary) AS AverageSalary,MAX(Salary) - MIN(Salary) AS SalaryDifferences
FROM Employees1
GROUP BY DepartmentID 

-- Task 9: Employee Performance Analysis
SELECT DepartmentID, AVG(Salary) AS AverageSalary,SUM(Salary) AS TotalSalary, COUNT(EmployeeID) AS EmployeeCount
FROM Employees1
GROUP BY DepartmentID
HAVING AVG(Salary) > 6000 AND SUM(Salary) > 20000 AND COUNT(EmployeeID) > 3
ORDER BY AVG(Salary) DESC

SELECT DepartmentID, AVG(Salary) AS AverageSalary
FROM Employees1
GROUP BY DepartmentID
HAVING AVG(Salary) > 6000
ORDER BY AVG(Salary) DESC

SELECT DepartmentID, COUNT(EmployeeID) AS EmployeeCount
FROM Employees1
GROUP BY DepartmentID
HAVING COUNT(EmployeeID) > 3
ORDER BY COUNT(EmployeeID) DESC

SELECT DepartmentID, SUM(Salary) AS TotalSalary
FROM Employees1
GROUP BY DepartmentID
HAVING SUM(Salary) > 20000
ORDER BY SUM(Salary) DESC

-- Task 10: Customer Spending Report
CREATE TABLE Customers1(
CustomerID INT PRIMARY KEY,
CustomerName VARCHAR(50)
) 

CREATE TABLE Orders2(
OrderID INT PRIMARY KEY,
CustomerID INT, 
Amount INT,
FOREIGN KEY (CustomerID) REFERENCES Customers1(CustomerID)
) 

INSERT INTO Customers1(CustomerID, CustomerName) 
VALUES(1, 'Ahmed'),
	(2, 'Sara'),
	(3, 'Ali'),
	(4, 'Mona'),
	(5, 'Khalid')

INSERT INTO Orders2(OrderID, CustomerID, Amount) 
VALUES(101, 1, 250.00),
	(102, 1, 300.00),
	(103, 2, 450.00),
	(104, 3, 700.00),
	(105, 5, 150.00)

SELECT C.CustomerID, C.CustomerName, SUM(Amount) AS TotalSpending
FROM Customers1 C, Orders2 O
WHERE C.CustomerID=O.CustomerID
GROUP BY C.CustomerID,C.CustomerName

SELECT C.CustomerID, C.CustomerName, AVG(Amount) AS AverageOrder
FROM Customers1 C, Orders2 O
WHERE C.CustomerID=O.CustomerID
GROUP BY C.CustomerID,C.CustomerName

SELECT C.CustomerID, C.CustomerName, AVG(OrderID) AS OrderCount
FROM Customers1 C, Orders2 O
WHERE C.CustomerID=O.CustomerID
GROUP BY C.CustomerID,C.CustomerName

SELECT C.CustomerID, C.CustomerName, SUM(Amount) AS TotalSpending
FROM Customers1 C, Orders2 O
WHERE C.CustomerID=O.CustomerID
GROUP BY C.CustomerID,C.CustomerName
HAVING SUM(Amount) >500

-- Task 11: Product Sales Summary 
CREATE TABLE Sales1(
SaleID INT PRIMARY KEY, 
ProductID INT , 
Quantity INT , 
Price INT 
)

INSERT INTO Sales1(SaleID, ProductID, Quantity, Price) 
VALUES (1, 101, 2, 50.00),
	(2, 102, 5, 30.00),
	(3, 103, 1, 120.00),
	(4, 104, 3, 75.50),
	(5, 105, 4, 40.00)

SELECT ProductID,SUM(Quantity*Price) AS TotalRevenue, SUM(Quantity) AS TotalQuantity, AVG(Price) AveragePrice
FROM Sales1
GROUP BY ProductID
HAVING SUM(Quantity*Price) > 1000

-- Task 12: Order Analysis with Aggregation

SELECT COUNT(OrderID) AS TotalOrders,SUM(Amount) AS TotalRevenue, AVG(Amount) AS AverageAmount, MAX(Amount) AS MaximumAmount, MIN(Amount) AS MinimumAmount
FROM Orders

SELECT CustomerID, COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY CustomerID
HAVING COUNT(OrderID) > 2

-- Task 13: Group + Join Challenge 
SELECT CustomerName,COUNT(OrderID) AS TotalCount,SUM(Amount) AS TotalSpend
FROM Customers C LEFT OUTER JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerName
HAVING SUM(Amount) > 1000
ORDER BY CustomerName DESC

-- Task 14: Advanced HAVING Practice 
SELECT DepartmentID,MAX(Salary) AS MaximumSalary,MIN(Salary) AS MinimumSalary,AVG(Salary) AS AvgerageSalary,COUNT(EmployeeID) AS EmpCount
FROM Employees
GROUP BY DepartmentID
HAVING MAX(Salary) > 8000 AND MIN(Salary) < 3000 AND AVG(Salary) BETWEEN 4000 AND 7000 AND COUNT(EmployeeID) >= 2

-- Task 15: Real Business Scenario
SELECT ProductName, SUM(Quantity * Price) AS TotalRevenue
FROM Sales S , Products P
WHERE S.ProductID = P.ProductID
GROUP BY P.ProductName

SELECT ProductName, SUM(Quantity) AS TotalQuantity
FROM Sales S , Products P
WHERE S.ProductID = P.ProductID
GROUP BY ProductName
ORDER BY TotalQuantity DESC

SELECT ProductName, SUM(Quantity * Price) AS TotalRevenue
FROM Sales S , Products P 
WHERE S.ProductID = P.ProductID
GROUP BY ProductName
ORDER BY TotalRevenue DESC

SELECT P.ProductID,ProductName
FROM Products P LEFT OUTER JOIN Sales S
ON P.ProductID = S.ProductID
WHERE SaleID IS NULL

-- Task 16: Multi-Level Aggregation 
SELECT DepartmentID,SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DepartmentID

SELECT DepartmentID,AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY DepartmentID

SELECT DepartmentID,SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DepartmentID
HAVING SUM(Salary) >(SELECT AVG(DepartmentTotal)
	FROM(SELECT SUM(Salary) AS DepartmentTotal
		FROM Employees
		GROUP BY DepartmentID) AS DeptTotals)

SELECT DepartmentID,SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DepartmentID
ORDER BY TotalSalary DESC

-- Task 17: Sales Time Analysis 
CREATE TABLE Sales2(
SaleID INT PRIMARY KEY, 
ProductID INT, 
Quantity INT,
Price INT, 
SaleDate DATE
)

INSERT INTO Sales2(SaleID, ProductID, Quantity, Price, SaleDate)
VALUES(1, 101, 2, 50.00, '2026-05-01'),
	(2, 102, 5, 30.00, '2026-05-01'),
	(3, 103, 1, 120.00, '2026-05-02'),
	(4, 104, 3, 75.50, '2026-05-03'),
	(5, 105, 4, 40.00, '2026-05-03')

SELECT SaleDate,SUM(Quantity * Price) AS TotalRevenue
FROM Sales2
GROUP BY SaleDate

SELECT MONTH(SaleDate) AS SaleMonth,SUM(Quantity * Price) AS TotalRevenue
FROM Sales2
GROUP BY MONTH(SaleDate)

SELECT TOP 1 SaleDate,SUM(Quantity * Price) AS TotalRevenue
FROM Sales2
GROUP BY SaleDate
ORDER BY TotalRevenue DESC

SELECT MONTH(SaleDate) AS SaleMonth,COUNT(SaleID) AS SalesCount
FROM Sales2
GROUP BY MONTH(SaleDate)

-- Task 18: Customer Loyalty Analysis 
SELECT C.CustomerID,C.CustomerName,COUNT(O.OrderID) AS OrderCount
FROM Customers C INNER JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName
HAVING COUNT(O.OrderID) > 5

SELECT C.CustomerID,C.CustomerName,AVG(O.Amount) AS AverageOrderValue
FROM Customers C INNER JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName
HAVING AVG(O.Amount) > 200

SELECT TOP 3 C.CustomerID,C.CustomerName, SUM(O.Amount) AS TotalSpending
FROM Customers C INNER JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName
ORDER BY TotalSpending DESC

SELECT C.CustomerID,C.CustomerName,COUNT(O.OrderID) AS OrderCount
FROM Customers C INNER JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName
HAVING COUNT(O.OrderID) = 1

-- Task 19: Product Category Performance 
CREATE TABLE Products1(
ProductID INT PRIMARY KEY,
ProductName VARCHAR(50), 
CategoryID INT ,
FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
) 

CREATE TABLE ales2(
SaleID INT PRIMARY KEY, 
ProductID INT, 
Quantity INT,
Price INT,
FOREIGN KEY (ProductID) REFERENCES Products1(ProductID)
)

CREATE TABLE Categories(
CategoryID INT PRIMARY KEY, 
CategoryName VARCHAR(50)
)

INSERT INTO Products1(ProductID, ProductName, CategoryID) 
VALUES(101, 'Laptop', 1),
	(102, 'Mouse', 1),
	(103, 'Keyboard', 1),
	(104, 'Chair', 2),
	(105, 'Desk', 2)

INSERT INTO Sales2(SaleID, ProductID, Quantity, Price)
VALUES(1, 101, 2, 500.00),
	(2, 102, 5, 25.00),
	(3, 103, 3, 45.00),
	(4, 104, 1, 150.00),
	(5, 105, 2, 200.00)

INSERT INTO Categories(CategoryID, CategoryName)
VALUES (1, 'Electronics'),
	(2, 'Furniture')

SELECT CAT.CategoryName,SUM(S.Quantity * S.Price) AS TotalRevenue,AVG(S.Quantity * S.Price) AS AvgProductRevenue
FROM Sales2 S
JOIN Products1 p 
ON S.ProductID = P.ProductID
JOIN Categories CAT 
ON P.CategoryID = CAT.CategoryID
GROUP BY CAT.CategoryName
HAVING SUM(S.Quantity * S.Price) > 5000

SELECT CAT.CategoryName, SUM(S.Quantity * S.Price) AS TotalRevenue
FROM Sales2 S
JOIN Products1 P ON S.ProductID = P.ProductID
JOIN Categories CAT ON P.CategoryID = CAT.CategoryID
GROUP BY CAT.CategoryName
ORDER BY TotalRevenue DESC

-- Task 20: Null Handling in Aggregation
SELECT COUNT(Salary) AS NonNullSalaryCount 
FROM Employees

SELECT DepartmentID, COUNT(EmployeeID) AS TotalEmployees, COUNT(Salary) AS WithSalary
FROM Employees
GROUP BY DepartmentID;

SELECT AVG(Salary) AS AvgSalary 

SELECT DepartmentID
FROM Employees
GROUP BY DepartmentID
HAVING COUNT(Salary) = 0 AND COUNT(*) > 0