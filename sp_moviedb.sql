-- OSU CS340 Intro to Databases 
-- Movie DB for Activities
-- PL/SQL to drop procedure 
DROP PROCEDURE  IF EXISTS sp_load_moviedb;
DELIMITER //
CREATE PROCEDURE sp_load_moviedb()
BEGIN
    -- Create database and use it
    -- un comment these if NOT using the CS340 database
    -- CREATE DATABASE IF NOT EXISTS `movie`;
    -- USE `movie`;
 
    SET FOREIGN_KEY_CHECKS=0;

    -- -----------------------------------------------------
    -- Table `movie-Customers`
    -- -----------------------------------------------------
    DROP TABLE IF EXISTS `movie-Customers`;

    CREATE TABLE IF NOT EXISTS `movie-Customers` (
      `MemberID` INT(11) NOT NULL AUTO_INCREMENT,
      `FirstName` VARCHAR(255) NULL DEFAULT NULL,
      `LastName` VARCHAR(255) NULL DEFAULT NULL,
      `Active` TINYINT(1) NULL DEFAULT 0,
      PRIMARY KEY (`MemberID`),
      UNIQUE INDEX `MemberID_UNIQUE` (`MemberID` ASC) VISIBLE
    ) ENGINE = InnoDB;

    -- Insert data into movie-Customers table
    INSERT INTO `movie-Customers` (`MemberID`, `FirstName`, `LastName`, `Active`) VALUES 
    (1001, 'Jacob', 'Smith', 1),
    (1002, 'Mark', 'Milan', 1),
    (1003, 'Cindy', 'Kirkpatrick', 1),
    (1004, 'Beth', 'Bingham', 1),
    (1005, 'Teresa', 'Brown', 1);

    -- -----------------------------------------------------
    -- Table `movie-Rentals`
    -- -----------------------------------------------------
    DROP TABLE IF EXISTS `movie-Rentals`;

    CREATE TABLE IF NOT EXISTS `movie-Rentals` (
      `RentalID` INT(11) NOT NULL,
      `CustomerID` INT(11) NOT NULL,
      PRIMARY KEY (`RentalID`, `CustomerID`),
      CONSTRAINT `fk-customerid`
        FOREIGN KEY (`CustomerID`)
        REFERENCES `movie-Customers` (`MemberID`)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
    ) ENGINE = InnoDB AUTO_INCREMENT = 27;

    -- Insert data into movie-Rentals table
    INSERT INTO `movie-Rentals` (`RentalID`, `CustomerID`) VALUES 
    (21, 1001),
    (22, 1001),
    (23, 1005),
    (24, 1003),
    (25, 1002),
    (26, 1004);

    -- -----------------------------------------------------
    -- Table `movie-Genre`
    -- -----------------------------------------------------
    DROP TABLE IF EXISTS `movie-Genre`;

    CREATE TABLE IF NOT EXISTS `movie-Genre` (
      `GenreID` VARCHAR(255) NOT NULL,
      `Description` VARCHAR(255) NULL DEFAULT NULL,
      PRIMARY KEY (`GenreID`)
    ) ENGINE = InnoDB;

    -- Insert data into movie-Genre table
    INSERT INTO `movie-Genre` (`GenreID`, `Description`) VALUES 
    ('Act', 'Action'),
    ('Child', 'Children\'s'),
    ('Com', 'Comedy'),
    ('Drm', 'Drama');

    -- -----------------------------------------------------
    -- Table `movie-Movies`
    -- -----------------------------------------------------
    DROP TABLE IF EXISTS `movie-Movies`;

    CREATE TABLE IF NOT EXISTS `movie-Movies` (
      `MovieID` INT(11) NOT NULL AUTO_INCREMENT,
      `Item` VARCHAR(255) NULL DEFAULT NULL,
      `GenreID` VARCHAR(255) NULL DEFAULT NULL,
      `Rating` VARCHAR(255) NULL DEFAULT NULL,
      `Active` TINYINT(1) NULL DEFAULT 0,
      PRIMARY KEY (`MovieID`),
      INDEX `GenreID` (`GenreID` ASC) VISIBLE,
      CONSTRAINT `movie-Movies_ibfk_1`
        FOREIGN KEY (`GenreID`)
        REFERENCES `movie-Genre` (`GenreID`)
    ) ENGINE = InnoDB AUTO_INCREMENT = 19;

    -- Insert data into movie-Movies table
    INSERT INTO `movie-Movies` (`MovieID`, `Item`, `GenreID`, `Rating`, `Active`) VALUES 
    (8, 'Football Follies', 'Com', 'G', 1),
    (10, 'Teddy Beary', 'Child', 'G', 0),
    (11, 'Mountain Mystery', 'Act', 'PG', 0),
    (12, 'Homerun Tommy', 'Act', 'G', 1),
    (14, 'Belly Bouncers', 'Com', 'R', 1),
    (18, 'Patty\'s Pets', 'Child', 'G', 1);

    -- -----------------------------------------------------
    -- Table `movie-RentalMovies`
    -- -----------------------------------------------------
    DROP TABLE IF EXISTS `movie-RentalMovies`;

    CREATE TABLE IF NOT EXISTS `movie-RentalMovies` (
      `RentalID` INT(11) NOT NULL DEFAULT 0,
      `MovieID` INT(11) NOT NULL DEFAULT 0,
      `RentalDate` DATETIME NULL DEFAULT NULL,
      `ReturnDate` DATETIME NULL DEFAULT NULL,
      PRIMARY KEY (`RentalID`, `MovieID`),
      INDEX `fk-movieid_idx` (`MovieID` ASC) VISIBLE,
      CONSTRAINT `fk-movieid`
        FOREIGN KEY (`MovieID`)
        REFERENCES `movie-Movies` (`MovieID`)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION,
      CONSTRAINT `fk-rentalid`
        FOREIGN KEY (`RentalID`)
        REFERENCES `movie-Rentals` (`RentalID`)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
    ) ENGINE = InnoDB;

    -- Insert data into movie-RentalMovies table
    INSERT INTO `movie-RentalMovies` (`RentalID`, `MovieID`, `RentalDate`, `ReturnDate`) VALUES 
    (21, 8, '2021-04-01 00:00:00', '2021-04-05 00:00:00'),
    (21, 11, '2021-04-01 00:00:00', '2021-04-05 00:00:00'),
    (22, 14, '2021-04-13 00:00:00', NULL),
    (24, 8, '2021-03-24 00:00:00', '2021-03-31 00:00:00'),
    (25, 12, '2021-04-02 00:00:00', '2021-04-04 00:00:00'),
    (26, 10, '2021-04-06 00:00:00', '2021-04-07 00:00:00'),
    (26, 14, '2021-04-06 00:00:00', '2021-04-07 00:00:00'),
    (26, 18, '2021-04-06 00:00:00', NULL);

    SET FOREIGN_KEY_CHECKS=1;
END //


DELIMITER ;
-- Use the following statement to call SP to load the movies database.
-- This will reset the schema back to the original state.
-- CALL sp_load_moviedb();