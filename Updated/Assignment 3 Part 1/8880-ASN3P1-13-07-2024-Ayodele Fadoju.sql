Assignment #3: Querying
Student Name: Ayodele Fadoju
Student #: 8904218
Course number: INFO8776
Professor name: Burak Kuzucu
Date Assigned: 03-07-2024
Date of evaluation: 13-07-2024




Section #1: Restoring Database

Method to restore .bak file

Access a Windows machine with SQL Server:
This could be a physical Windows PC, 
Ensure SQL Server and SQL Server Management Studio (SSMS) are installed

Restore the .bak file:

Open SSMS and connect to your SQL Server instance
Right-click on "Databases" in the Object Explorer

Choose "Restore Database"
Select "Device" as the source and browse to your .bak file
Complete the restore process

	CREATE DATABASE WRPARKINGAFADOJU4218


Section #2: Basic Queries

USE WRParkingEnforcement

All Columns and Rows from ParkingTickets Table

	SELECT * FROM ParkingTickets;

Specific Columns for Fines $100 or More

	SELECT ADDRESS, STREET, REASON, VIOFINE FROM ParkingTickets WHERE VIOFINE >= 100;

Tickets Without a Reason

	SELECT ISSUEDATE, STREET, VIOFINE
	FROM ParkingTickets
	WHERE REASON IS NULL 
	ORDER BY ISSUEDATE DESC;

Tickets from 2020 with Street Like 'University'

	SELECT * 
	FROM ParkingTickets
	WHERE ISSUEDATE LIKE '2020%'
	AND STREET LIKE 'University%'
	ORDER BY ISSUEDATE ASC;

Section #3: Advanced Queries

Total Tickets and Sum of Fines per Year

	SELECT YEAR(ISSUEDATE) AS Year, COUNT(*) AS TotalTickets, SUM(VIOFINE) AS TotalFines
	FROM ParkingTickets
	GROUP BY YEAR(ISSUEDATE);

Total Tickets and Average Fine per Year with 10,000 or More Fines

	SELECT YEAR(ISSUEDATE) AS Year, COUNT(*) AS TotalTickets, AVG(VIOFINE) AS AverageFine
	FROM ParkingTickets
	GROUP BY YEAR(ISSUEDATE)
	HAVING COUNT(*) >= 10000;

2018 Ticket Statistics by Street

	SELECT STREET, COUNT(*) AS TotalTickets, AVG(VIOFINE) AS AverageFine, MIN(VIOFINE) AS MinFine, MAX(VIOFINE) AS MaxFine, SUM(VIOFINE) AS TotalFines
	FROM ParkingTickets
	WHERE YEAR(ISSUEDATE) = 2018
	GROUP BY STREET
	ORDER BY TotalTickets DESC;

