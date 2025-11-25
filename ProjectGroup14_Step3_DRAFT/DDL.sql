/* 
=========================================================
Author: Adam Ewert and Johnathan Ferman
Project: Car Dealership Database
Description: 
This SQL script defines and populates a dealership database 
with Customers, Cars, Sales, TestDrives, and an intersection 
table (Sales_Has_Cars) to model the many-to-many relationship 
between Sales and Cars.
=========================================================
*/

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS Sales_Has_Cars;
DROP TABLE IF EXISTS TestDrive;
DROP TABLE IF EXISTS Sales;
DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Cars;
DROP TABLE IF EXISTS Customers;

SET FOREIGN_KEY_CHECKS = 1;

-- ==============================================
-- Customers Table
-- ==============================================
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    FirstName VARCHAR(145) NOT NULL,
    LastName VARCHAR(145) NOT NULL,
    Email VARCHAR(245) NOT NULL UNIQUE,
    Phone VARCHAR(20) NOT NULL UNIQUE,
    Address VARCHAR(250) NOT NULL,
    CreditScore INT NOT NULL
);

INSERT INTO Customers (FirstName, LastName, Email, Phone, Address, CreditScore) VALUES
('John', 'Doe', 'john.doe@example.com', '555-1234', '123 Elm St', 750),
('Jane', 'Smith', 'jane.smith@example.com', '555-5678', '456 Oak St', 800),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-8765', '789 Pine St', 720),
('Bob', 'Brown', 'bob.brown@example.com', '555-4321', '321 Maple St', 690);

COMMIT;

-- ==============================================
-- Cars Table
-- ==============================================
CREATE TABLE Cars (
    CarID INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    Model VARCHAR(145) NOT NULL,
    Year YEAR(4) NOT NULL,
    Make VARCHAR(140) NOT NULL,
    Price DECIMAL(19,2) NOT NULL,
    Status ENUM('Sold', 'Not Sold') NOT NULL,
    Stock INT NOT NULL,
    Mileage VARCHAR(145) NOT NULL,
    Color VARCHAR(145) NOT NULL,
    Horsepower VARCHAR(145) NOT NULL
);

INSERT INTO Cars (Model, Year, Make, Price, Status, Stock, Mileage, Color, Horsepower) VALUES
('Model S', 2020, 'Tesla', 79999.99, 'Not Sold', 5, '15000', 'Red', '670'),
('Civic', 2019, 'Honda', 21999.99, 'Not Sold', 10, '30000', 'Blue', '158'),
('Mustang', 2021, 'Ford', 55999.99, 'Sold', 0, '10000', 'Black', '450'),
('Camry', 2018, 'Toyota', 24999.99, 'Not Sold', 7, '40000', 'White', '203');

COMMIT;

-- ==============================================
-- OrderDetails Table
-- ==============================================
CREATE TABLE OrderDetails (
    OrderID INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    CarID INT NOT NULL,
    SalePrice DECIMAL(19,2) NOT NULL,
    FOREIGN KEY (CarID) REFERENCES Cars(CarID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO OrderDetails (CarID, SalePrice) VALUES
(1, 79999.99),
(2, 21999.99),
(3, 55999.99);

COMMIT;

-- ==============================================
-- Sales Table
-- ==============================================
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    CustomerID INT NOT NULL,
    OrderID INT NOT NULL,
    SaleDate DATE NOT NULL,
    TotalAmount DECIMAL(19,2) NOT NULL,
    PaymentMethod ENUM('Cash', 'Credit Card', 'Debit Card') NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES OrderDetails(OrderID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO Sales (CustomerID, OrderID, SaleDate, TotalAmount, PaymentMethod) VALUES
(1, 1, '2023-01-15', 79999.99, 'Credit Card'),
(2, 2, '2023-02-20', 21999.99, 'Cash'),
(3, 3, '2023-03-10', 55999.99, 'Debit Card');

COMMIT;

-- ==============================================
-- Sales_Has_Cars Intersection Table
-- ==============================================
CREATE TABLE Sales_Has_Cars (
    Sales_SaleID INT NOT NULL,
    Cars_CarID INT NOT NULL,
    PRIMARY KEY (Sales_SaleID, Cars_CarID),
    FOREIGN KEY (Sales_SaleID) REFERENCES Sales(SaleID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (Cars_CarID) REFERENCES Cars(CarID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO Sales_Has_Cars (Sales_SaleID, Cars_CarID) VALUES
(1, 1),
(2, 2),
(3, 3);

COMMIT;

-- ==============================================
-- TestDrive Table
-- ==============================================
CREATE TABLE TestDrive (
    TestDriveID INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    CustomerID INT NOT NULL,
    CarID INT NOT NULL,
    ScheduleDate DATE NOT NULL,
    Status ENUM('Scheduled', 'Completed', 'Cancelled') NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (CarID) REFERENCES Cars(CarID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO TestDrive (CustomerID, CarID, ScheduleDate, Status) VALUES
(1, 2, '2023-04-01', 'Scheduled'),
(2, 1, '2023-04-05', 'Completed'),
(3, 3, '2023-04-10', 'Cancelled');

COMMIT;