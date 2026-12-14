/*
============================================================
        KASI FRESH GROCERS DATABASE ASSIGNMENT
        Questions 1.1 - 1.8
============================================================

This script creates and manages a database for Kasi Fresh
Grocers, including suppliers, branches, products, customers,
orders and order items.

============================================================
*/


/*
============================================================
1.1 CREATE DATABASE
============================================================
*/

CREATE DATABASE KasiFreshGrocersDB;
GO

USE KasiFreshGrocersDB;
GO


/*
============================================================
1.2 CREATE SUPPLIERS TABLE
============================================================

This table stores information about the suppliers that
provide products to Kasi Fresh Grocers.
============================================================
*/

CREATE TABLE Suppliers
(
    SupplierID int IDENTITY(1,1) PRIMARY KEY,
    SupplierName varchar(50) NOT NULL,
    ContactEmail varchar(50),
    Province varchar(50) NOT NULL
);
GO


/*
============================================================
1.2 CREATE BRANCHES TABLE
============================================================

This table stores information about the different
Kasi Fresh Grocers branches.
============================================================
*/

CREATE TABLE Branches
(
    BranchID int IDENTITY(1,1) PRIMARY KEY,
    BranchName varchar(50) NOT NULL,
    Township varchar(50) NOT NULL,
    Province varchar(50) NOT NULL,
    ManagerName varchar(50) NOT NULL
);
GO


/*
============================================================
1.2 CREATE PRODUCTS TABLE
============================================================

This table stores the products sold by Kasi Fresh Grocers.
SupplierID is a foreign key that connects each product
to its supplier.
============================================================
*/

CREATE TABLE Products
(
    ProductID int PRIMARY KEY,
    ProductName varchar(100) NOT NULL,
    Category varchar(50) NOT NULL,
    UnitPrice decimal(10,2) NOT NULL,
    SupplierID int NOT NULL,

    FOREIGN KEY (SupplierID)
        REFERENCES Suppliers(SupplierID)
);
GO


/*
============================================================
1.2 CREATE CUSTOMERS TABLE
============================================================

This table stores customer information and their
loyalty programme details.
============================================================
*/

CREATE TABLE Customers
(
    CustomerID int PRIMARY KEY,
    FirstName varchar(50) NOT NULL,
    LastName varchar(50) NOT NULL,
    Email varchar(50) NOT NULL,
    Phone varchar(20),
    LoyaltyTier varchar(20) NOT NULL,
    SignupDate date NOT NULL,
    LoyaltyPoints int NOT NULL DEFAULT 0
);
GO


/*
============================================================
1.2 CREATE ORDERS TABLE
============================================================

This table records customer orders. CustomerID connects
the order to a customer, while BranchID identifies the
branch where the order was placed.
============================================================
*/

CREATE TABLE Orders
(
    OrderID int PRIMARY KEY,
    CustomerID int NOT NULL,
    BranchID int NOT NULL,
    OrderDate date NOT NULL,
    PaymentMethod varchar(30) NOT NULL,

    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    FOREIGN KEY (BranchID)
        REFERENCES Branches(BranchID)
);
GO


/*
============================================================
1.2 CREATE ORDERITEMS TABLE
============================================================

This table records the individual products included
in each customer order.

Quantity represents how many units were purchased.
UnitPrice represents the price of one unit.
============================================================
*/

CREATE TABLE OrderItems
(
    OrderItemID int PRIMARY KEY,
    OrderID int NOT NULL,
    ProductID int NOT NULL,
    Quantity int NOT NULL,
    UnitPrice decimal(10,2) NOT NULL,

    FOREIGN KEY (OrderID)
        REFERENCES Orders(OrderID),

    FOREIGN KEY (ProductID)
        REFERENCES Products(ProductID)
);
GO


/*
============================================================
1.3 INSERT DATA INTO SUPPLIERS
============================================================

Eight suppliers are inserted into the Suppliers table.
============================================================
*/

INSERT INTO Suppliers
    (SupplierName, ContactEmail, Province)
VALUES
    ('Harvest Pulse', 'dispatch@harvestpulse.com', 'Gauteng'),
    ('Earth Yield', 'supply@earthyield.net', 'Gauteng'),
    ('Orbit Supply', 'hub@orbitsupply.com', 'Western Cape'),
    ('Meridian Goods', 'logistics@meridiangoods', 'Western Cape'),
    ('Apex Provision', 'info@apexprovision.com', 'Western Cape'),
    ('BioSource Collective', 'partner@biosourcecollective.org', 'Limpopo'),
    ('Nexus Transit', 'tracking@nexustransit.net', 'Limpopo'),
    ('Mkhize Goods', 'partner@mkhizegoods.com', 'Gauteng');
GO


/*
============================================================
1.3 INSERT DATA INTO BRANCHES
============================================================

Eight branches are created using the specified townships.
============================================================
*/

INSERT INTO Branches
    (BranchName, Township, Province, ManagerName)
VALUES
    ('Kasi Fresh Corner Hub', 'Soweto', 'Gauteng', 'Blessing Nwele'),
    ('Kasi Fresh Mzansi Mart', 'Alexandra', 'Gauteng', 'Emily Smith'),
    ('Kasi Fresh Village Square', 'Khayelitsha', 'Western Cape', 'Christian Jobe'),
    ('Kasi Fresh Ubuntu', 'Umlazi', 'KwaZulu-Natal', 'Fortunaid Ralefatana'),
    ('Kasi Fresh Station Bazaar', 'Mamelodi', 'Gauteng', 'Lehlogonolo Mathupa'),
    ('Kasi Fresh Local Plaza', 'Mdantsane', 'Eastern Cape', 'Pete Washington'),
    ('Kasi Fresh Essentials', 'Tembisa', 'Gauteng', 'Jonathan Brown'),
    ('Kasi Fresh Promenade', 'Galeshewe', 'Northern Cape', 'Lufuno Nenjelele');
GO


/*
============================================================
1.3 INSERT DATA INTO PRODUCTS
============================================================

Eight products are added. Each SupplierID must match an
existing supplier.
============================================================
*/

INSERT INTO Products
    (ProductID,ProductName, Category, UnitPrice, SupplierID)
VALUES
    (1,'Oranges', 'Seasonal fruits', 19.99, 2),
    (2,'Avocado', 'Organic & specialised produce', 11.80, 1),
    (3,'Biodegradable plastic bags', 'Eco-friendly packaging', 1.99, 6),
    (4,'Beef brisket', 'Meat', 55.99, 5),
    (5,'Bulk boerewors', 'Meat', 39.99, 5),
    (6,'Cheddar cheese', 'Premium dairy', 30.99, 4),
    (7,'Full cream milk', 'Premium dairy', 99.90, 4),
    (8,'Amasi(sour milk) bottles', 'Fast-moving dairy', 29.99, 7),
    (9,'2L Spaletta drinks', 'Beverage & Soft drinks', 13.00, 3),
    (10,'Maize meal', 'Bulk grains & carbohydrates', 29.99, 8),
    (11,'Cake flour', 'Bulk grains & carbohydrates', 21.99, 8);
GO


/*
============================================================
1.3 INSERT DATA INTO CUSTOMERS
============================================================

Eight customers are added to the loyalty programme.
LoyaltyPoints starts at zero and can be updated by the
stored procedure in Question 1.7.
============================================================
*/

INSERT INTO Customers
    (CustomerID,FirstName, LastName, Email, Phone, LoyaltyTier, SignupDate, LoyaltyPoints)
VALUES
    (1,'Lukhanyo', 'Jenge', 'lukhanyo@gmail.com', '0738665550', 'Gold', '2020-01-31','61'),
    (2,'Wanga', 'Mthembu',	'wmthembu@gmail.com', '0616069449', 'Gold',	'2019-06-23','75'),
    (3,'Rocky',	'Zille', 'zille99@gmail.com', '0813031030',	'Silver','2024-11-03','49'),
    (4,'Mary', 'Wiggly', 'wiggly@gmail.com', '0827650909', 'Gold', '2022-02-12','68'),
    (5,'Josaih', 'Alfred', 'josaih@gmail.com', '0649998030', 'Bronze', '2026-04-24','25'),
    (6,'Phenyo', 'Nenzhelele', 'phenyo13@gmail.com', '0845017040', 'Gold', '2020-12-05', '70'),
    (7,'Elizabeth',	'Angelo', 'lizzy21@gmail.com', '0747075643', 'Silver', '2025-12-29', '47'),
    (8,'Vuyelwa', 'Ncedisa', 'vuyiN@gmail.com',	'0716905423', 'Bronze',	'2024-10-17', '36'),
    (9,'Matipa', 'Nkosi', 'matipa09@gmail.com',	'0629995128', 'Gold', '2021-08-22',	'66'),
    (10,'Helen', 'Houston',	'Helenhouston@gmail.com', '0676543210',	'Silver', '2023-05-28', '59');
GO


/*
============================================================
1.3 INSERT DATA INTO ORDERS
============================================================

Eight customer orders are added. CustomerID and BranchID
must match existing records.
============================================================
*/

INSERT INTO Orders
    (OrderID,CustomerID, BranchID, OrderDate, PaymentMethod)
VALUES
    (1, 1, 3,'2026-08-01', 'Card'),
    (2, 2, 1,'2026-07-28', 'Cash'),
    (3, 8, 6,'2026-07-15', 'Mobile'),
    (4, 9, 7,'2026-04-10', 'Cash'),
    (5, 3, 2,'2026-03-15', 'Mobile'),
    (6, 5, 5,'2026-11-22', 'Card'),
    (7, 7, 8,'2026-10-10', 'Cash'),
    (8, 10,8,'2026-03-19', 'Card'),
    (9, 6, 4,'2026-07-13', 'Card'),
    (10, 4,1,'2026-09-11', 'Cash'),
    (11, 4,1,'2026-09-12', 'Mobile');
GO


/*
============================================================
1.3 INSERT DATA INTO ORDERITEMS
============================================================

Each row represents a product purchased as part of an order.

UnitPrice is the price of ONE unit of the product.
For example, Quantity = 2 and UnitPrice = 19.99 means
two products were purchased at R19.99 each.
============================================================
*/

INSERT INTO OrderItems
    (OrderItemID,OrderID, ProductID, Quantity, UnitPrice)
VALUES
    (1, 11, 1, 2,19.99),
    (2, 10, 11, 1,21.99),
    (3, 9, 2, 4,11.80),
    (4, 8, 10, 1,29.99),
    (5, 7, 3, 3,1.99),
    (6, 6, 9, 2,13.00),
    (7, 5, 4, 1,55.99),
    (8, 4, 8, 2,29.99),
    (9, 3, 5, 3,39.99),
    (10,2, 7, 2,99.90),
    (11,1, 6, 1,16.80);       
GO


/*
============================================================
1.4(a) TOTAL REVENUE PER BRANCH
============================================================

This query calculates revenue for each branch by
multiplying the quantity sold by the unit price.
The results are grouped by branch and displayed from
highest revenue to lowest revenue.
============================================================
*/

SELECT Branches.BranchName,
       SUM(OrderItems.Quantity * OrderItems.UnitPrice) AS TotalRevenue
FROM Branches
INNER JOIN Orders
    ON Branches.BranchID = Orders.BranchID
INNER JOIN OrderItems
    ON Orders.OrderID = OrderItems.OrderID
GROUP BY Branches.BranchName
ORDER BY TotalRevenue DESC;
GO


/*
============================================================
1.4(b) CUSTOMERS WHO HAVE NOT ORDERED IN THE LAST 90 DAYS
============================================================

This query uses a LEFT JOIN to keep all customers.
IS NULL identifies customers who do not have a matching
order within the last 90 days.
============================================================
*/

SELECT Customers.CustomerID,
       Customers.FirstName,
       Customers.LastName,
       Customers.Email
FROM Customers
LEFT JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
    AND Orders.OrderDate >= DATEADD(DAY, -90, GETDATE())
WHERE Orders.OrderID IS NULL
ORDER BY Customers.LastName, Customers.FirstName;
GO


/*
============================================================
1.5 CREATE NON-CLUSTERED INDEX
============================================================

This index is created on Orders.CustomerID because this
foreign key is frequently used when searching for a
customer's orders.
============================================================
*/

CREATE NONCLUSTERED INDEX IX_Orders_CustomerID
ON Orders(CustomerID);
GO
/*
============================================================
1.5 CREATE ORDER AUDIT TABLE
============================================================

This table stores a copy of each newly inserted OrderItems
record. AuditID uniquely identifies each audit entry.
============================================================
*/

CREATE TABLE OrderAudit
(
    AuditID int IDENTITY(1,1) PRIMARY KEY,
    OrderItemID int NOT NULL,
    OrderID int NOT NULL,
    ProductID int NOT NULL,
    Quantity int NOT NULL,
    ActionDate datetime2 NOT NULL DEFAULT SYSDATETIME(),
    ActionType varchar(20) NOT NULL
);
GO

/*
============================================================
1.5 CREATE ORDERITEMS AUDIT TRIGGER
============================================================

This trigger fires after a new record is inserted into
OrderItems and records the inserted information in the
OrderAudit table.
============================================================
*/

CREATE TRIGGER trg_OrderItems_Audit
ON OrderItems
AFTER INSERT
AS
BEGIN

    INSERT INTO OrderAudit
        (OrderItemID, OrderID, ProductID, Quantity, ActionDate, ActionType)
    SELECT
        OrderItemID,
        OrderID,
        ProductID,
        Quantity,
        SYSDATETIME(),
        'INSERT'
    FROM inserted;

END;
GO

/*
============================================================
1.6 CREATE SALES SUMMARY VIEW
============================================================

This view combines information from Orders, Customers,
OrderItems and Products to create a sales report.

LineTotal is calculated as Quantity multiplied by UnitPrice.
============================================================
*/

CREATE VIEW vw_SalesSummary
AS
SELECT
    Orders.OrderID,
    Customers.FirstName + ' ' + Customers.LastName AS CustomerName,
    Products.ProductName,
    OrderItems.Quantity,
    OrderItems.UnitPrice,
    OrderItems.Quantity * OrderItems.UnitPrice AS LineTotal,
    Orders.OrderDate
FROM Orders
INNER JOIN Customers
    ON Orders.CustomerID = Customers.CustomerID
INNER JOIN OrderItems
    ON Orders.OrderID = OrderItems.OrderID
INNER JOIN Products
    ON OrderItems.ProductID = Products.ProductID;
GO


/*
============================================================
DISPLAY THE SALES SUMMARY VIEW
============================================================
*/

SELECT *
FROM vw_SalesSummary;
GO


/*
============================================================
1.7 STORED PROCEDURE - UPDATE LOYALTY POINTS
============================================================

This procedure uses a WHILE loop to process each customer.

Customers receive 1 loyalty point for every R5 spent.
The customer's total spending is calculated from their
orders and order items, and their LoyaltyPoints value
is updated.
============================================================
*/

CREATE PROCEDURE UpdateLoyaltyPoints
AS
BEGIN
    BEGIN TRY

        DECLARE @CustomerID int = 1;
        DECLARE @MaxCustomerID int;
        DECLARE @TotalSpend decimal(10,2);
        DECLARE @LoyaltyPoints int;

        SELECT @MaxCustomerID = MAX(CustomerID)
        FROM Customers;

        WHILE @CustomerID <= @MaxCustomerID
        BEGIN

            SELECT @TotalSpend =
                ISNULL(SUM(OrderItems.Quantity * OrderItems.UnitPrice), 0)
            FROM Orders
            INNER JOIN OrderItems
                ON Orders.OrderID = OrderItems.OrderID
            WHERE Orders.CustomerID = @CustomerID;

            SET @LoyaltyPoints = FLOOR(@TotalSpend / 5);

            UPDATE Customers
            SET LoyaltyPoints = @LoyaltyPoints
            WHERE CustomerID = @CustomerID;

            SET @CustomerID = @CustomerID + 1;

        END;

        PRINT 'Loyalty points updated successfully.';

    END TRY

    BEGIN CATCH

        PRINT 'An error occurred while updating loyalty points.';
        PRINT ERROR_MESSAGE();

    END CATCH
END;
GO


/*
============================================================
EXECUTE THE LOYALTY POINTS PROCEDURE
============================================================
*/

EXEC UpdateLoyaltyPoints;
GO


/*
============================================================
DISPLAY UPDATED CUSTOMER LOYALTY POINTS
============================================================
*/

SELECT CustomerID,
       FirstName,
       LastName,
       LoyaltyTier,
       LoyaltyPoints
FROM Customers;
GO


/*
============================================================
1.8 DATABASE SECURITY
============================================================

Create a SQL Server login for a reporting user.

NOTE:
The login is created at the SQL Server level.
============================================================
*/

CREATE LOGIN KasiReportLogin
WITH PASSWORD = 'REPLACE_WITH_A_STRONG_UNIQUE_PASSWORD';
GO


/*
============================================================
1.8 CREATE DATABASE USER
============================================================

The database user connects the SQL Server login to the
KasiFreshGrocersDB database.
============================================================
*/

USE KasiFreshGrocersDB;
GO

CREATE USER KasiFreshReporter
FOR LOGIN KasiReportLogin;
GO


/*
============================================================
1.8 CREATE REPORTING ROLE
============================================================

This role is intended for users who only need to read
database information for reporting purposes.
============================================================
*/

CREATE ROLE ReportingRole;
GO


/*
============================================================
1.8 GRANT SELECT PERMISSION
============================================================

The reporting role is given SELECT permission only,
allowing users to read data without changing it.
============================================================
*/

GRANT SELECT TO ReportingRole;
GO


/*
============================================================
1.8 ADD USER TO REPORTING ROLE
============================================================

This adds KasiReportUser to the read-only reporting role.
============================================================
*/

ALTER ROLE ReportingRole
ADD MEMBER KasiFreshReporter;
GO


/*
============================================================
END OF KASI FRESH GROCERS DATABASE ASSIGNMENT
============================================================
*/