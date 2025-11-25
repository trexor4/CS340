
set Foreign_Key_Checks=0;
DROP TABLE IF EXISTS Customers;
set Foreign_Key_Checks=1;
-- If we want to create the table if it doesn't exist, or replace an existing
-- table with the same name

CREATE TABLE `Customers` (
  `CustomerID` int(11) NOT NULL AUTO_INCREMENT,
  `CustomerName` varchar(50) DEFAULT NULL,
  `AddressLine1` varchar(50) DEFAULT NULL,
  `AddressLine2` varchar(50) DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `State` varchar(50) DEFAULT NULL,
  `PostalCode` varchar(50) DEFAULT NULL,
  `YTDPurchases` decimal(19,2) DEFAULT NULL,
  PRIMARY KEY (`CustomerID`)
);

INSERT INTO Customers (CustomerName, AddressLine1, AddressLine2, City, State, PostalCode, YTDPurchases)
VALUES 
('Bike World','60025 Bollinger Canyon Road',NULL,'San Ramon','California','94583',NULL),
('Metro Sports','482505 Warm Springs Blvd',NULL,'Fremont','California','94536',NULL),
('Home Depot','123490 Loko Springs Ave',NULL,'Portland','Oregon','97123',NULL);


CREATE TABLE TermsCode (
    TermsCodeID varchar(50) NOT NULL PRIMARY KEY,
    Description varchar(50)
);

insert into TermsCode (TermsCodeID, Description)
VALUES
    ('NET30', 'Payment due in 30 days.'),
    ('NET15', 'Payment due in 15 days.'),
    ('210NET30','2% discount in 10 days Net 30');


create table Invoices (
    InvoiceID int not null AUTO_INCREMENT primary key,
    CustomerID int,
    InvoiceDate datetime,
    TermsCodeID varchar(50),
    TotalDue decimal(19,2),
    foreign key (CustomerID) references Customers(CustomerID),
    foreign key (TermsCodeID) references TermsCode(TermsCodeID)
);

insert into Invoices (CustomerID, InvoiceDate, TotalDue, TermsCodeID)
VALUES
(2, '2014-02-07', 2388.98, 'NET30'),
(1, '2014-02-02', 2443.35, '210NET30'),
(1, '2014-02-09', 8752.32, 'NET30');
