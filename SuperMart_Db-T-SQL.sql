T-CAPSTONE PROJECT

------------------------------------------------------


CREATE TABLE Customer  (
CustomerID INT PRIMARY KEY,
FirstName VARCHAR(50) NOT NULL,
LastName VARCHAR(50) NOT NULL,
City VARCHAR(50) NOT NULL,
Phone VARCHAR(50),
Email VARCHAR(70),
Country VARCHAR (55)
);
-- Creation of the first CustomersID.
 
CREATE TABLE ORDERS(
 OrderID INT Primary Key NOT NULL,
 CUstomerID INT NOT NULL,
 OrderDate VARCHAR(55) NOT NULL,
 StatusCode VARCHAR(70) NOT NULL,
 TotalAmount INT NOT NULL
 );
 
 -- Creation of the second ordersID, .

 INSERT INTO Customer 
 ( CustomerID,FirstName, LastName, City, Phone, Email, Country)
 VALUES
 (1001, 'Kulani','Sithole','Johannesburg','+27737771001','kulai.sithole@gmail.com', 'South Africa'),
 (1002, 'Mihlali', 'Mazaleni','Daverton','+2789008092','mihlai.mazaleni@gmail.com', 'South Africa'),
 (1003, 'Lebogang', 'Sekgota', 'Pretoria', '+278900835', 'lebogang.sekgota@gmail.com', 'South Africa'),
 (1004, 'Percy', 'Felix', 'Witbank', '+27867098909','percy.felix@gmail.com', 'South Africa'),
 (1005, 'Rachel', ' Lekker', 'polokwane', '+2760895576', 'rachel.lekker@gmail.com', 'South Africa'),
 (1006, 'Lerato', 'Sello', 'Elim', '+27789096560', 'lerato.sello@gmail.com', 'South Africa'),
 (1007, 'Katlego', 'Rali',' Rustenburg','+27867890534','katlego.rali@gmail.com', 'South Africa');
 -- insertited the values on the columns.
 SELECT*
 FROM Customer;

SELECT *
 FROM ORDERS;
 INSERT INTO ORDERS
 (OrderID, CustomerID, OrderDate, StatusCode, TotalAmount)
 VALUES
 (72001, 1001, '07/08/2026', 'P', R250),
 (71002, 1002, '08/08/2026', 'D', R500),
 (73003, 1003, '08/08/2026', 'P', R300),
 (10000, 1010, '11/08/2026', 'C', R400),
 (74004, 1004, '11/08/2026', 'D', R180),
 (75005, 1005, '10/08/2026', 'D', R340),
 (40000, 1013, '10/08/2026', 'C', R540),
 (76006, 1006, '05/08/2026', 'P', R670),
 (20000, 1000, '07/08/2026', 'C', R320),
 (77007, 1007, '08/08/2026', 'D', R170);
 SELECT *
 FROM Customer;

 INSERT INTO ORDERS
  (OrderID, CustomerID, OrderDate, StatusCode, TotalAmount)
 VALUES
 (00000, 'Unknown', '07/08/2026', '-' , '_'); 
INSERT INTO Customer
  ( CustomerID,FirstName, LastName, City, Phone, Email)
 VALUES
 (10000, 'Unknown','Unknown','Johannesburg','-','nod@gmail.com','South Africa'),
 (100021, 'Cate', 'Mfulo','Daverton','0000000000','cate.mfulo@gmail.com','South Africa');
 
SELECT *
FROM ORDERS;

SELECT *
FROM Customer;
INSERT INTO ORDERS
(OrderID, CustomerID, OrderDate, StatusCode, TotalAmount)
VALUES
 (001001, 0000, '03/01/2026', '-' , '-');
 SELECT *
 FROM ORDERS;

SELECT *
FROM Customer;


INSERT INTO Customer (Country)
VALUES
('South Africa'),
('South Africa'),
('South Africa'),
('South Africa'),
('South Africa'),
('South Africa'),
('South Africa'),
('South Africa'),
('South Africa'),
('South Africa'),
('South Africa');
-- I 

DROP TABLE Customer;

DROP TABLE ORDERS;

-- Activity 3--
--On this activity, the concatensting method is used 
SELECT
    CustomerID,
    FirstName + ' ' + LastName AS CustomerName,
    Country,
    City,
    COALESCE(Phone, 'No Phone Number') AS PhoneNumber
FROM Customer;
--ACTIBVITY 4;
-- Selection of Cities withn the Gauteng Province. only diisplaying the customer full name, City and email Address.
SELECT
    FirstName + ' ' + LastName AS CustomerName,
    Email,
    City
FROM Customer
WHERE City IN ('Johannesburg', 'Pretoria', 'Daverton');
-- second part of Activity 4;
SELECT
    OrderID,
    CustomerID,
    OrderDate,
    StatusCode,
    TotalAmount

FROM Orders
WHERE OrderDate
BETWEEN '2026-08-05'
AND '2026-08-10';

--- activity 5(SQL inner,Left 
/*-- for this activity we are using the joining methods or parameters to join, 
   report of customers who have placed orders.*/

   --Inner join
SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    O.OrderID,
    O.OrderDate,
    O.TotalAmount
FROM Customer AS C
INNER JOIN Orders AS O
ON C.CustomerID = O.CustomerID;

-- Left Join
-- the aim is for the department to identify customers who have not yet ordered.
SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
       O.OrderID,
       O.OrderDate,
           O.TotalAmount
FROM Customer AS C
LEFT JOIN Orders AS O
          ON C.CustomerID = O.CustomerID;
--Right Join
-- aim for this join is that the manager must be able to view every order on the system including the oirders which did not matchh the customer records.
SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    O.OrderID,
    O.OrderDate,
    O.TotalAmount
FROM Customer AS C
RIGHT JOIN Orders AS O
ON C.CustomerID = O.CustomerID;

-- The full outer Join
-- the aim here is for the database administrator to perform data intergrity audit.
SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    O.OrderID,
    O.OrderDate,
    O.TotalAmount
          FROM Customer AS C
           FULL JOIN Orders AS O
              ON C.CustomerID = O.CustomerID;

--Activity six(Sorting,Aggregation,Date and String Functions).
---the aim for the Customer relations Manager to have a Customer directory
-- Using the Length method to get the length of the first name for the customers in the customers name ascending prder alphabetically.
-- The fiest Task;
SELECT
    UPPER(FirstName + ' ' + LastName) AS CustomerName,
    Country,
    LEN(FirstName) AS FirstNameLength
             FROM Customer
ORDER BY FirstName ASC;

--The second TASK;
-- the aim is to is for the salkes Maneger to analyse Customer distribution across different countries
SELECT
    Country,
    COUNT(CustomerID) AS TotalCustomers
FROM Customer
GROUP BY Country
ORDER BY TotalCustomers DESC;

--The Third Task;
--The aim is to provide the finance department requires an order summary report.
SELECT
    COUNT(OrderID) AS TotalOrders,
    AVG(TotalAmount) AS AverageOrderAmount,
    MAX(TotalAmount) AS HighestOrder,
    MIN(TotalAmount) AS LowestOrder
FROM ORDERS;

--Task 4 of Activity 4;
-- The OIperatioms Manager wants to review order acativity.
--Sorted and ordered by ascending pordeer
SELECT
    OrderID,
    OrderDate,
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth,
    DATEDIFF(DAY, OrderDate, GETDATE()) AS DaysSinceOrder
FROM Orders
ORDER BY TotalAmount DESC;

--ACTIVITY 7(ADVANCE QURIES and Stored.)
-- Fpr Section A.
-- aim is for the sakes mANGER TO analyse cstomer purchsing activity.
SELECT
    CustomerID,
    FirstName + ' ' + LastName AS CustomerName,
    Country
FROM Customer
WHERE CustomerID IN
(
    SELECT CustomerID
    FROM Orders
);
--For section B;
--Creating a reusable report to show customer order activity.
--Using the Create Key-Word

CREATE VIEW CustomerOrders AS
SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    O.OrderDate,
    O.TotalAmount
FROM Customer C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID;

SELECT *
FROM Customer;

--Creation of the Commomn Table Expression that calculates the tota;l number of orders placed by each Customer and displays
WITH CustomerOrderCount AS
(
    SELECT
        CustomerID,
        COUNT(OrderID) AS NumberOfOrders
    FROM Orders
    GROUP BY CustomerID
)
SELECT
    C.FirstName + ' ' + C.LastName AS CustomerName,
    CO.NumberOfOrders
FROM Customer C
INNER JOIN CustomerOrderCount CO
ON C.CustomerID = CO.CustomerID;

--For Sectioin C.
-- Creation of a procedure and the aim for it it, id to accept a customerIDA an input parameter and returns the following information and retuns the information taht displays.
CREATE PROCEDURE GetCustomerOrders
    @CustomerID INT
AS
BEGIN
    SELECT
        OrderID,
        OrderDate,
        StatusCode,
        TotalAmount
    FROM Orders
    WHERE CustomerID = @CustomerID;
END;

EXEC GetCustomerOrders @CustomerID = 1;

















