ASSIGNMENT 4: EXTRACT, TRANSFORM, LOAD
Student Name: Ayodele Fadoju
Student #: 8904218
Course number: INFO8776
Professor name: Burak Kuzucu
Date of evaluation: 03-08-2024



Section 1: Building Database and Adding Inventory

CREATE DATABASE FurnitureItems
GO

USE FurnitureItems
GO

CREATE TABLE FurnitureInventory
(
	ProductCode VARCHAR(15) PRIMARY KEY NOT NULL,
	ProductDescription VARCHAR(150) NOT NULL,
	ProductLine VARCHAR(15) NOT NULL,
	ProductGroup VARCHAR(15) NOT NULL,
	ProductColour VARCHAR(15) NOT NULL,
	[Length] INT NOT NULL,
	Width INT NOT NULL,
	Height INT NOT NULL,
	[Weight] INT NOT NULL,
	Price DECIMAL(10,2) NOT NULL,
	Class CHAR(1) NOT NULL,
	IOH INT NULL
)
SELECT * FROM FurnitureInventory



Section #2: ETL Import
Screenshots and captions Included in Word document



Section #3: Views

Creating the "ProductLines" View
CREATE VIEW ProductLines AS
SELECT 
    ProductLine, 
    COUNT(*) AS ItemCount, 
    SUM(IOH) AS TotalInventory, 
    SUM(IOH * Price) AS InventoryValue
FROM 
    FurnitureInventory
GROUP BY 
    ProductLine;

SELECT * FROM ProductLines;


Creating the "ProductGroups" View
CREATE VIEW ProductGroups AS
SELECT 
    ProductLine, 
    ProductColour, 
    COUNT(*) AS ItemCount, 
    AVG(Price) AS AveragePrice, 
    SUM(IOH) AS TotalInventory
FROM 
    FurnitureInventory
GROUP BY 
    ProductLine, 
    ProductColour;

SELECT * FROM ProductGroups;


Creating the "ProductClasses" View
CREATE VIEW ProductClasses AS
SELECT 
    Class, 
    COUNT(*) AS ItemCount, 
    AVG(Price) AS AveragePrice, 
    SUM(IOH) AS TotalInventory, 
    SUM(IOH * Price) AS InventoryValue
FROM 
    FurnitureInventory
GROUP BY 
    Class;

SELECT * FROM ProductClasses;



Section #4: ETL Export

Screenshots and captions Included in Word document