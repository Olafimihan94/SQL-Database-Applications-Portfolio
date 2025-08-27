ASSIGNMENT 3 PART 2: QUERYING
Student Name: AYODELE FADOJU
Student #: 8904218
Course number: INFO8776
Professor name: BURAK KUZUCU
Due Date: 20-07-2024


Introduction

This assignment involves an exploration of how to create and manipulate a flight tracking database. The tasks include developing tables for planes, passengers, and flights, with relevant data inserted into these tables. I will thus conduct SQL queries that can manage the flight information with efficiency in regard to data integrity and accuracy through the use of foreign key constraints. This exercise will demonstrates my practical application of database management skills and the importance of structured data storage in real-world scenarios.


Section #1: Building Database

Open the “Assignment 3 - Part 2 Create DB.sql” file in SQL Server, change the database name for the CREATE DATABASE and USE statement to “FlightTracker” + your first initial, last name and last 4 digits of your student number added to the end of the table name.  E.g. FlightTracker BSmith0942.  Then run the script and close the file

CREATE DATABASE FlightTrackerDBAppsAfadoju4218
GO

USE FlightTrackerDBAppsAfadoju4218
GO

CREATE TABLE Planes
(
	ID INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	Manufacture VARCHAR(15) NOT NULL,
	Model VARCHAR(25) NOT NULL,
	PassengerCapacity INT NOT NULL,
	CargoCapacity INT NOT NULL,
	FuelRange INT NOT NULL
)

CREATE TABLE Passenger
(
	ID INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	FirstName VARCHAR(25) NOT NULL,
	LastName VARCHAR(50) NOT NULL,
	Nationality VARCHAR(25) NOT NULL
)

CREATE TABLE Flights
(
	ID INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	FlightNumber INT NOT NULL,
	PlaneID INT NOT NULL,
	Departure VARCHAR(25) NOT NULL,
	Destination VARCHAR(25) NOT NULL,
	BoardingTime DATETIME NOT NULL
)

CREATE TABLE FlightDetails
(
	ID INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	FlightID INT NOT NULL,
	PassengerID INT NOT NULL,
)

CREATE TABLE Luggage
(
	ID INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	PassengerID INT NOT NULL,
	FlightID INT NOT NULL,
	ItemWeight INT NOT NULL,
	Oversized BIT NOT NULL
)
GO

ALTER TABLE Flights
	ADD FOREIGN KEY (PlaneID) REFERENCES Planes(ID)

ALTER TABLE FlightDetails
	ADD FOREIGN KEY (FlightID) REFERENCES Flights(ID)

ALTER TABLE FlightDetails
	ADD FOREIGN KEY (PassengerID) REFERENCES Passenger(ID)

ALTER TABLE Luggage
	ADD FOREIGN KEY (PassengerID) REFERENCES Passenger(ID)

ALTER TABLE Luggage
	ADD FOREIGN KEY (FlightID) REFERENCES Flights(ID)
GO


Open the “Assignment 3 - Part 2 Load DB.sql” file in SQL Server.
	Add your first name, last name and nationality to the INSERT statement as Passenger
	Add a new flight to the Flights table
	Run the script

INSERT INTO Planes ( Manufacture, Model, PassengerCapacity, CargoCapacity, FuelRange )
VALUES
	( 'Boeing', '737-700', 149, 1826, 5500 ),
	( 'Boeing', '737-600', 149, 1826, 5400 ),
	( 'Airbus', 'A320', 195, 1321, 6112 ),
	( 'Airbus', 'A319', 160, 978, 6945 )

INSERT INTO Passenger ( FirstName, LastName, Nationality )
VALUES
	( 'Bob', 'Smith', 'Canadian' ),
	( 'James', 'Maker', 'American' ),
	( 'Melissa', 'Travels', 'Canadian' ),
	( 'Yogesh', 'Kaur', 'Indian' ),
	( 'Amit', 'Singh', 'Indian' ),
	( 'Praghti', 'Patel', 'Indian' ),
	( 'Howard', 'Benz', 'American' ),
	( 'Kate', 'Wents', 'Canadian' ),
	( 'William', 'Wilson', 'American' ),
	( 'Timothy', 'Harden', 'American' ),
	( 'Todd', 'Walker', 'American' ),
	( 'Hans', 'Hohen', 'German' ),
	( 'Amanpreet', 'Kaur', 'Indian' ),
	( 'Constance', 'Xing', 'Canadian' ),
	( 'Brian', 'Butler', 'Canadian' ),
	( 'Susan', 'Walker', 'American' ),
	( 'Carly', 'Rensen', 'Canadian' ),
	( 'Charlie', 'McPhail', 'Canadian' ),
	( 'Armaan', 'Singh', 'Indian' ),
	( 'Sukhwinder', 'Patel', 'Indian' ),
	( 'Kristen', 'Pailing', 'Canadian' ),
	( 'Paulo', 'Gomez', 'Mexican' ),
	( 'Pauline', 'Gomez', 'Mexican' ),
	( 'Ivana', 'Travel', 'Polish' ),
	( 'Praghti', 'Sharma', 'Indian' ),
	( 'Sagar', 'Wenton', 'Indian' ),
	( 'Nalin', 'Singh', 'Indian' ),
	( 'Comfort', 'Smith', 'South African' ),
	( 'Issac', 'Chassim', 'South African' ),
	( 'Uma', 'Thompson', 'Canadian' ),
	( 'Francis', 'Kandler', 'Canadian' ),
	( 'Henry', 'Winkler', 'American' ),
	( 'Kelly', 'Kents', 'American' ),
	( 'Kelly', 'Daniels', 'Canadian' ),
	( 'Tania', 'Dartman', 'American' ),
	( 'Franz', 'Frankford', 'German' ),
	( 'Darshan', 'Kaur', 'Indian' ),
	( 'Adam', 'Marsh', 'American' ),
	( 'Amy', 'Erickson', 'American' ),
	( 'Bondie', 'Wineart', 'Canadian' ),
	( 'Chris', 'Kristopher', 'Canadian' ),
	( 'Christine', 'Homefront', 'American' ),
	( 'Darius', 'Maker', 'American' ),
	( 'Sanjana', 'Patel', 'Indian' ),
	( 'Erica', 'Hosmer', 'German' ),
	( 'Frank', 'Harden', 'Canadian' ),
	( 'George', 'Classman', 'American' ),
	( 'Hardik', 'Singh', 'Indian' ),
	( 'Ingrid', 'Angolis', 'Mexican' ),
	( 'Justin', 'Time', 'Canadian' ),
	( 'Kolton', 'Car', 'Canadian' ),
	( 'Lenord', 'Sheldon', 'American' ),
	( 'Lance', 'Legstrong', 'American' ),
	( 'Mary', 'Star', 'Canadian' ),
	( 'Mindy', 'Hillsong', 'Scottish' ),
	( 'Otto', 'Klaus', 'German' ),
	( 'Olsen', 'Tanner', 'German' ),
	( 'Penny', 'Kingstong', 'Canadian' ),
	( 'Patricia', 'Darsh', 'German' ),
	( 'Tracy', 'Oleman', 'Canadian' ),
	( 'Lovepreet', 'Patel', 'Indian' ),
	( 'Ayodele', 'Fadoju', 'Nigerian' )


INSERT INTO Flights ( FlightNumber, PlaneID, Departure, Destination, BoardingTime )
VALUES
	( 600, 1, 'Toronto', 'Montego Bay',	'2022-05-30 9:30' ),
	( 610, 1, 'Montego Bay', 'Toronto',	'2022-06-09 10:30' ),
	( 620, 2, 'Vancouver', 'Calgary', '2022-06-09 13:00' ),
	( 630, 2, 'Calgary', 'Vancouver', '2022-06-10 8:00' ),
	( 640, 4, 'Toronto', 'Halifax', '2022-06-11 11:00' ),
	( 650, 4, 'Halifax', 'Toronto', '2022-06-13 8:00' ),
	( 660, 5, 'Lagos', 'Toronto', '2023-09-07 7:30' )

INSERT INTO Flights (FlightNumber, PlaneID, Departure, Destination, BoardingTime)
VALUES
    (600, 1, 'Toronto', 'Montego Bay', '2022-05-30 09:30'),
    (610, 1, 'Montego Bay', 'Toronto', '2022-06-09 10:30'),
    (620, 2, 'Vancouver', 'Calgary', '2022-06-09 13:00'),
    (630, 2, 'Calgary', 'Vancouver', '2022-06-10 08:00'),
    (640, 4, 'Toronto', 'Halifax', '2022-06-11 11:00'),
    (650, 4, 'Halifax', 'Toronto', '2022-06-13 08:00'),
    (660, 4, 'Lagos', 'Toronto', '2023-09-07 07:30');


INSERT INTO FlightDetails ( FlightID, PassengerID )
VALUES 
	( 1, 1 ),
	( 1, 2 ),
	( 1, 3 ),
	( 1, 4 ),
	( 1, 9 ),
	( 1, 10 ),
	( 1, 11 ),
	( 1, 13 ),
	( 1, 14 ),
	( 1, 15 ),
	( 1, 17 ),
	( 1, 20 ),
	( 1, 21 ),
	( 1, 25 ),
	( 1, 26 ),
	( 1, 27 ),
	( 1, 29 ),
	( 1, 30 ),
	( 1, 51 ),
	( 1, 52 ),
	( 1, 53 ),
	( 1, 44 ),
	( 1, 45 ),
	( 1, 46 ),
	( 1, 47 ),
	( 1, 48 ),
	( 2, 9 ),
	( 2, 10 ),
	( 2, 11 ),
	( 2, 13 ),
	( 2, 14 ),
	( 2, 15 ),
	( 2, 17 ),
	( 2, 20 ),
	( 2, 21 ),
	( 2, 25 ),
	( 2, 26 ),
	( 2, 40 ),
	( 2, 41 ),
	( 2, 42 ),
	( 2, 60 ),
	( 3, 5 ),
	( 3, 6 ),
	( 3, 7 ),
	( 3, 30 ),
	( 3, 31 ),
	( 3, 32 ),
	( 3, 33 ),
	( 3, 34 ),
	( 3, 35 ),
	( 3, 36 ),
	( 3, 37 ),
	( 3, 38 ),
	( 3, 39 ),
	( 4, 17 ),
	( 4, 20 ),
	( 4, 21 ),
	( 4, 25 ),
	( 4, 26 ),
	( 4, 40 ),
	( 4, 41 ),
	( 4, 42 ),
	( 4, 60 ),
	( 4, 5 ),
	( 4, 6 ),
	( 4, 7 ),
	( 4, 30 ),
	( 4, 31 ),
	( 4, 32 ),
	( 4, 33 ),
	( 4, 34 ),
	( 4, 35 ),
	( 4, 36 ),
	( 4, 37 ),
	( 5, 30 ),
	( 5, 51 ),
	( 5, 52 ),
	( 5, 53 ),
	( 5, 44 ),
	( 5, 45 ),
	( 5, 46 ),
	( 5, 47 ),
	( 5, 48 ),
	( 5, 61 ),
	( 5, 10 ),
	( 5, 11 ),
	( 5, 13 ),
	( 5, 18 ),
	( 5, 15 ),
	( 6, 53 ),
	( 6, 44 ),
	( 6, 45 ),
	( 6, 46 ),
	( 6, 47 ),
	( 6, 48 ),
	( 6, 61 ),
	( 6, 10 ),
	( 6, 11 ),
	( 6, 13 ),
	( 6, 18 ),
	( 6, 15 )

INSERT INTO Luggage ( PassengerID, FlightID, ItemWeight, Oversized )
VALUES
	( 1, 1, 44, 0 ),
	( 2, 1, 12, 0 ),
	( 3, 1, 29, 0 ),
	( 4, 1, 5, 0 ),
	( 9, 1, 13, 0 ),
	( 10, 1, 30, 0 ),
	( 11, 1, 9, 0 ),
	( 13, 1, 17, 0 ),
	( 14, 1, 38, 0 ),
	( 15, 1, 77, 1 ),
	( 17, 1, 38, 0 ),
	( 27, 1, 46, 0 ),
	( 29, 1, 40, 0 ),
	( 30, 1, 12, 0 ),
	( 51, 1, 34, 0 ),
	( 52, 1, 11, 0 ),
	( 53, 1, 36, 0 ),
	( 44, 1, 16, 0 ),
	( 48, 1, 32, 0 ),
	( 13, 2, 7, 0 ),
	( 14, 2, 21, 0 ),
	( 15, 2, 27, 0 ),
	( 17, 2, 42, 0 ),
	( 20, 2, 33, 0 ),
	( 21, 2, 46, 0 ),
	( 25, 2, 15, 0 ),
	( 26, 2, 88, 1 ),
	( 40, 2, 37, 0 ),
	( 41, 2, 38, 0 ),
	( 5, 3, 49, 0 ),
	( 6, 3, 40, 0 ),
	( 7, 3, 7, 0 ),
	( 30, 3, 46, 0 ),
	( 31, 3, 14, 0 ),
	( 32, 3, 43, 0 ),
	( 33, 3, 35, 0 ),
	( 34, 3, 9, 0 ),
	( 35, 3, 13, 0 ),
	( 36, 3, 65, 1 ),
	( 37, 3, 48, 0 ),
	( 38, 3, 47, 0 ),
	( 39, 3, 16, 0 ),
	( 17, 4, 20, 0 ),
	( 20, 4, 7, 0 ),
	( 21, 4, 28, 0 ),
	( 25, 4, 27, 0 ),
	( 26, 4, 22, 0 ),
	( 40, 4, 32, 0 ),
	( 41, 4, 9, 0 ),
	( 42, 4, 18, 0 ),
	( 60, 4, 10, 0 ),
	( 5, 4, 33, 0 ),
	( 6, 4, 32, 0 ),
	( 7, 4, 49, 0 ),
	( 30, 4, 43, 0 ),
	( 53, 5, 45, 0 ),
	( 44, 5, 37, 0 ),
	( 45, 5, 28, 0 ),
	( 46, 5, 16, 0 ),
	( 47, 5, 38, 0 ),
	( 48, 5, 21, 0 ),
	( 61, 5, 79, 1 ),
	( 10, 5, 20, 0 ),
	( 53, 6, 39, 0 ),
	( 44, 6, 46, 0 ),
	( 45, 6, 9, 0 ),
	( 46, 6, 33, 0 ),
	( 47, 6, 32, 0 ),
	( 48, 6, 17, 0 ),
	( 61, 6, 14, 0 ),
	( 10, 6, 110, 1 ),
	( 11, 6, 34, 0 ),
	( 13, 6, 47, 0 ),
	( 18, 6, 22, 0 ),
	( 15, 6, 36, 0 )


Section #2: Basic Joins

Write a SELECT statement that INNER JOINs the Passenger and FilghtDetails tables return the FirstName, LastName and Nationality columns.  Sort the data by Nationality, LastName and then FirstName


SELECT p.FirstName, p.LastName, p.Nationality
FROM Passenger p
INNER JOIN FlightDetails fd ON p.ID = fd.PassengerID
ORDER BY p.Nationality, p.LastName, p.FirstName;


Write a SELECT statement that INNER JOINs the Luggage and the Flights tables return the FlightNumber, ItemWeight and Oversized columns.  Sort the data by FlightNumber and ItemWeight descending

SELECT f.FlightNumber, l.ItemWeight, l.Oversized
FROM Luggage l
INNER JOIN Flights f ON l.FlightID = f.ID
ORDER BY f.FlightNumber, l.ItemWeight DESC;


Write a SELECT statement that LEFT JOINs the Planes and the Flights table return the Manufacture, Model, PassengerCapacity, CargoCapacity, FuelRange, FlightNumber columns

SELECT pl.Manufacture, pl.Model, pl.PassengerCapacity, pl.CargoCapacity, pl.FuelRange, f.FlightNumber
FROM Planes pl
LEFT JOIN Flights f ON pl.ID = f.PlaneID;


Write a SELECT statement that LEFT JOINs the Passenger and Luggage tables returns the FirstName, LastName, Nationality and ItemWeight columns.  Add the WHERE condition to ItemWeight returning only the NULL values.  Sort by Nationality and ItemWeight

SELECT p.FirstName, p.LastName, p.Nationality, l.ItemWeight
FROM Passenger p
LEFT JOIN Luggage l ON p.ID = l.PassengerID
WHERE l.ItemWeight IS NULL
ORDER BY p.Nationality, l.ItemWeight;


Section #3: Advanced Joins

Write a SELECT statement that INNER JOINs the Flights and the FlightDetails tables that groups by the FlightNumber.  Return the FlightNumber and the COUNT of the Passengers on each flight.  Sort by the COUNT of the Passengers


SELECT f.FlightNumber, COUNT(fd.PassengerID) AS PassengerCount
FROM Flights f
INNER JOIN FlightDetails fd ON f.ID = fd.FlightID
GROUP BY f.FlightNumber
ORDER BY PassengerCount;


Write a SELECT statement that INNER JOINs the Flights, Luggage and Planes tables that groups by FlightNumber, Manufacture, Model, CagroCapacity.  Return the FlightNumber, Manufacture, Model, CagroCapacity, the COUNT of the Luggage on each flight and then SUM of the ItemWeight.  Sort by the COUNT of the Passengers


SELECT f.FlightNumber, pl.Manufacture, pl.Model, pl.CargoCapacity,
       COUNT(l.ID) AS LuggageCount, SUM(l.ItemWeight) AS TotalItemWeight
FROM Flights f
INNER JOIN Luggage l ON f.ID = l.FlightID
INNER JOIN Planes pl ON f.PlaneID = pl.ID
GROUP BY f.FlightNumber, pl.Manufacture, pl.Model, pl.CargoCapacity
ORDER BY LuggageCount;


Write a SELECT statement that INNER JOINs the Flights, Planes, FlightDetails and Passengers tables, LEFT JOIN the Luggage table that groups by FlightNumber, Manufacture, Model, Departure, Destination and Nationality.  Return the FlightNumber, Manufacture, Model, Departure, Destination and Nationality columns, then COUNT of the Passengers on each flight, COUNT the amount of Luggage on each flight, and then SUM and AVG of the ItemWeight.  Add a filter to only show flights HAVING more than 5 passengers on it

SELECT f.FlightNumber, pl.Manufacture, pl.Model, f.Departure, f.Destination, p.Nationality,
       COUNT(fd.PassengerID) AS PassengerCount,
       COUNT(l.ID) AS LuggageCount,
       SUM(l.ItemWeight) AS TotalItemWeight,
       AVG(l.ItemWeight) AS AvgItemWeight
FROM Flights f
INNER JOIN Planes pl ON f.PlaneID = pl.ID
INNER JOIN FlightDetails fd ON f.ID = fd.FlightID
INNER JOIN Passenger p ON fd.PassengerID = p.ID
LEFT JOIN Luggage l ON l.FlightID = f.ID AND l.PassengerID = p.ID
GROUP BY f.FlightNumber, pl.Manufacture, pl.Model, f.Departure, f.Destination, p.Nationality
HAVING COUNT(fd.PassengerID) > 5;


Conclusion:

This assignment provides very clear explanations of database design and management basics. I have learned how to handle relational data and integrity via foreign key constraints by creating tables and inserting data into them. This hands-on experience scenario gained in querying and managing information on flights underlines the role that organized data plays in operational efficiency and decision making. All in all, it is a well-rounded exercise on the central role of databases in storing structured information and retrieving it. 


Reference

Week 7: Data Query Language - INFO8881-24S-Sec5-Database Applications. (2024). Desire2learn.com.
https://conestoga.desire2learn.com/d2l/le/content/1122344/Home?itemIdentifier=D2L.LE.Content.ContentObject.ModuleCO-23669833

Week 9: Advanced Query Design - INFO8881-24S-Sec5-Database Applications. (2024). Desire2learn.com.
https://conestoga.desire2learn.com/d2l/le/content/1122344/Home?itemIdentifier=D2L.LE.Content.ContentObject.ModuleCO-23669835

Week 10: Joins and Saving Queries - INFO8881-24S-Sec5-Database Applications. (2024). Desire2learn.com.
https://conestoga.desire2learn.com/d2l/le/content/1122344/Home?itemIdentifier=D2L.LE.Content.ContentObject.ModuleCO-23669836
