-- phpMyAdmin SQL Dump
-- version 5.2.2-1.el9.remi
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 24, 2025 at 06:17 PM
-- Server version: 10.11.14-MariaDB-log
-- PHP Version: 8.4.15

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cs340_ewerta`
--

-- --------------------------------------------------------

--
-- Stand-in structure for view `Calendar_Dimensions`
-- (See below for the actual view)
--
CREATE TABLE `Calendar_Dimensions` (
`FullDate` varchar(23)
,`DayOfYr` date
,`Month` int(3)
,`Day` int(3)
,`Quarter` int(2)
,`Years` int(5)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `Customer_Dimensions`
-- (See below for the actual view)
--
CREATE TABLE `Customer_Dimensions` (
`customerId` int(11)
,`CustomerName` varchar(255)
,`CustomerCity` varchar(255)
,`CustomerState` varchar(255)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `Employee_Dimensions`
-- (See below for the actual view)
--
CREATE TABLE `Employee_Dimensions` (
`EmployeeID` int(11)
,`EmployeeFirstName` varchar(255)
,`EmployeeLastName` varchar(255)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `Product_Dimensions`
-- (See below for the actual view)
--
CREATE TABLE `Product_Dimensions` (
`ProductID` varchar(255)
,`ProductName` varchar(255)
,`ProductPrice` decimal(19,4)
,`ProductCategory` varchar(255)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `Sales_Facts`
-- (See below for the actual view)
--
CREATE TABLE `Sales_Facts` (
`FullDate` varchar(23)
,`CustomerID` int(11)
,`EmployeeID` int(11)
,`ProductID` varchar(255)
,`UnitsSold` int(11)
,`DollarSold` decimal(19,4)
);

-- --------------------------------------------------------

--
-- Structure for view `Calendar_Dimensions` exported as a table
--
DROP TABLE IF EXISTS `Calendar_Dimensions`;
CREATE TABLE`Calendar_Dimensions`(
    `FullDate` varchar(23) COLLATE utf8mb4_general_ci DEFAULT NULL,
    `DayOfYr` date DEFAULT NULL,
    `Month` int(3) DEFAULT NULL,
    `Day` int(3) DEFAULT NULL,
    `Quarter` int(2) DEFAULT NULL,
    `Years` int(5) DEFAULT NULL
);

-- --------------------------------------------------------

--
-- Structure for view `Customer_Dimensions` exported as a table
--
DROP TABLE IF EXISTS `Customer_Dimensions`;
CREATE TABLE`Customer_Dimensions`(
    `customerId` int(11) NOT NULL,
    `CustomerName` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
    `CustomerCity` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
    `CustomerState` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
);

-- --------------------------------------------------------

--
-- Structure for view `Employee_Dimensions` exported as a table
--
DROP TABLE IF EXISTS `Employee_Dimensions`;
CREATE TABLE`Employee_Dimensions`(
    `EmployeeID` int(11) NOT NULL,
    `EmployeeFirstName` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
    `EmployeeLastName` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
);

-- --------------------------------------------------------

--
-- Structure for view `Product_Dimensions` exported as a table
--
DROP TABLE IF EXISTS `Product_Dimensions`;
CREATE TABLE`Product_Dimensions`(
    `ProductID` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
    `ProductName` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
    `ProductPrice` decimal(19,4) DEFAULT NULL,
    `ProductCategory` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL
);

-- --------------------------------------------------------

--
-- Structure for view `Sales_Facts` exported as a table
--
DROP TABLE IF EXISTS `Sales_Facts`;
CREATE TABLE`Sales_Facts`(
    `FullDate` varchar(23) COLLATE utf8mb4_general_ci DEFAULT NULL,
    `CustomerID` int(11) DEFAULT NULL,
    `EmployeeID` int(11) DEFAULT NULL,
    `ProductID` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
    `UnitsSold` int(11) DEFAULT NULL,
    `DollarSold` decimal(19,4) DEFAULT NULL
);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
