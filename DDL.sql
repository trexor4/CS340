set Foreign_Key_Checks=0;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Cars;
DROP TABLE IF EXISTS Sales;
DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS TestDrive;
set Foreign_Key_Checks=1;


create table Customers (
    CustomerID int primary key auto_increment not null,
    FirstName varchar(145) not null,
    LastName varchar(145) not null,
    Email varchar(245) not null unique,
    Phone varchar(20) not null unique,
    Address varchar(250) not null,
    CreditScore int not null
);

insert into Customers (FirstName, LastName, Email, Phone, Address, CreditScore) values
('John', 'Doe', 'john.doe@example.com', '555-1234', '123 Elm St', 750),
('Jane', 'Smith', 'jane.smith@example.com', '555-5678', '456 Oak St', 800),
('Alice', 'Johnson', 'alice.johnson@example.com', '555-8765', '789 Pine St', 720),
('Bob', 'Brown', 'bob.brown@example.com', '555-4321', '321 Maple St', 690);

create table Cars (
    CarID int primary key auto_increment not null,
    Model varchar(145) not null,
    Year year(4) not null,
    Make varchar(140) not null,
    Price decimal(10,2) not null,
    Status enum('Sold', 'Available') not null,
    Stock int not null,
    Mileage int not null,
    Color varchar(145) not null,
    Horsepower int not null
);

insert into Cars (Model, Year, Make, Price, Status, Stock, Mileage, Color, Horsepower) values
('Model S', 2020, 'Tesla', 79999.99, 'Available', 5, 15000, 'Red', 670),
('Civic', 2019, 'Honda', 21999.99, 'Available', 10, 30000, 'Blue', 158),
('Mustang', 2021, 'Ford', 55999.99, 'Sold', 2, 10000, 'Black', 450),
('Camry', 2018, 'Toyota', 24999.99, 'Available', 7, 40000, 'White', 203);

create table OrderDetails (
    OrderID int primary key  auto_increment not null,
    CarID int not null,
    SalePrice decimal(10,2) not null,
    foreign key (CarID) references Cars(CarID)
);

insert into OrderDetails (CarID, SalePrice) values
(1, 79999.99),
(2, 21999.99),
(3, 55999.99);


create table Sales (
    SaleID int primary key auto_increment not null,
    CustomerID int not null,
    OrderID int not null,
    SaleDate date not null,
    TotalAmount decimal(10,2) not null,
    PaymentMethod enum('Cash','Credit Card','Debit Card') not null,
    foreign key (OrderID) references OrderDetails(OrderID),
    foreign key (CustomerID) references Customers(CustomerID)
);

insert into Sales (CustomerID, OrderID, SaleDate, TotalAmount, PaymentMethod) values
(1, 1, '2023-01-15', 79999.99, 'Credit Card'),
(2, 2, '2023-02-20', 21999.99, 'Cash'),
(3, 3, '2023-03-10', 55999.99, 'Debit Card');

create table TestDrive (
    TestDriveID int primary key auto_increment not null,
    CustomerID int not null,
    CarID int not null,
    ScheduleDate date not null,
    Status enum('Scheduled','Completed','Cancelled') not null,
    foreign key (CustomerID) references Customers(CustomerID),
    foreign key (CarID) references Cars(CarID)
);

insert into TestDrive (CustomerID, CarID, ScheduleDate, Status) values
(1, 2, '2023-04-01', 'Scheduled'),
(2, 1, '2023-04-05', 'Completed'),
(3, 3, '2023-04-10', 'Cancelled');

