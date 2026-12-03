CREATE DATABASE DataTransformer;
USE DataTransformer;

CREATE TABLE CustomerTable
(Customerid INT PRIMARY KEY,
Firstname VARCHAR(50),
Lastname VARCHAR(50),
Email VARCHAR (30),
RegistrationDate DATE);

INSERT INTO CustomerTable(Customerid,Firstname,Lastname,Email,RegistrationDate)
VALUE(1,'Jhon','Doe','john.doe@email.com','2022-03-15'),
(2,'Jane','Smith','jane.smith@email.com','2021-11-02');



CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2)
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);




CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

INSERT INTO Employees
(EmployeeID, FirstName, LastName, Department, HireDate, Salary)
VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);


SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount 
FROM CustomerTable c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;



SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM CustomerTable c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;


SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM CustomerTable c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;




SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM CustomerTable c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID

UNION

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM CustomerTable c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;




SELECT *
FROM CustomerTable
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (
        SELECT AVG(TotalAmount)
        FROM Orders
    )
);


SELECT * from Employees WHERE salary >(select AVG(salary)from Employees);


SELECT OrderId, YEAR(Orderdate) AS OrderYear,
MONTH(Orderdate) as OrderMonth
FROM Orders;


SELECT
    OrderID,
    OrderDate,
    CURDATE() AS CurrentDate,
    DATEDIFF(CURDATE(), OrderDate) AS DifferenceInDays
FROM Orders;


SELECT
    OrderID,
    DATE_FORMAT(OrderDate, '%d-%b-%Y') AS FormattedDate
FROM Orders; 


SELECT
    CustomerID,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM CustomerTable;


SELECT
    CustomerID,
    REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedFirstName
FROM CustomerTable;

 

SELECT
    UPPER(FirstName) AS UpperFirstName,
    LOWER(LastName) AS LowerLastName
FROM CustomerTable;



SELECT
    CustomerID,
    TRIM(Email) AS TrimmedEmail
FROM CustomerTable;



SELECT
    OrderID,
    OrderDate,
    TotalAmount,
    SUM(TotalAmount) OVER (
        ORDER BY OrderDate, OrderID
    ) AS RunningTotal
FROM Orders;



SELECT
    OrderID,
    TotalAmount,
    RANK() OVER (
        ORDER BY TotalAmount DESC
    ) AS OrderRank
FROM Orders;




SELECT
    OrderID,
    TotalAmount,
    CASE
        WHEN TotalAmount > 1000 THEN '10% Discount'
        WHEN TotalAmount > 500 THEN '5% Discount'
        ELSE '0% Discount'
    END AS Discount
FROM Orders;




SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary,
    CASE
        WHEN Salary >= 55000 THEN 'High'
        WHEN Salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;




