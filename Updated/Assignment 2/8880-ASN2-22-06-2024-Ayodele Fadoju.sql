Assignment #2: Data Manipulation
Student Name: Ayodele Fadoju
Student #: 8904218
Course number: INFO8776
Professor name: Burak Kuzucu
Date Assigned: 19-06-2024
Date of evaluation: 22-06-2024


USE ConcertPromoter;
GO

ALTER DATABASE ConcertPromoter SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO

Section #1: Preparing our database

DROP DATABASE ConcertPromoter
GO

CREATE DATABASE ConcertPromoter
GO

USE ConcertPromoter
GO

CREATE TABLE Person
(
	PersonID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	FirstName VARCHAR(25) NOT NULL,
	LastName VARCHAR(35) NOT NULL,
	DOB DATE NOT NULL,
	FavouriteGenreID INT NOT NULL,
	FavouriteArtistID INT NOT NULL,
	PhoneNumber BIGINT NOT NULL,
	Email VARCHAR(1000) NOT NULL
)

CREATE TABLE Concert
(
	ConcertID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	VenueID INT NOT NULL,
	TicketPrice DECIMAL(8,2) NOT NULL,
	ConcertDateAndTime SMALLDATETIME NOT NULL,
	AgeGroupID INT NOT NULL,
	PersonID INT NOT NULL,
	ArtistID INT NOT NULL
)

CREATE TABLE Genre
(
	GenreID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	Genre VARCHAR(15) NOT NULL
)

CREATE TABLE Artist
(
	ArtistID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	Artist VARCHAR(25) NOT NULL,
	GenreID INT,
	CrewMembers TINYINT NOT NULL
)

CREATE TABLE Venue
(
	VenueID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	Venue VARCHAR(150) NOT NULL
)

CREATE TABLE AgeGroup
(
	AgeGroupID INT NOT NULL PRIMARY KEY IDENTITY(1,1),
	AgeGroup VARCHAR(15) NOT NULL
)
GO

-- Person Table
ALTER TABLE Person
	ADD FOREIGN KEY (FavouriteGenreID) REFERENCES Genre(GenreID)

ALTER TABLE Person
	ADD FOREIGN KEY (FavouriteArtistID) REFERENCES Artist(ArtistID)

-- Concert Table
ALTER TABLE Concert
	ADD FOREIGN KEY (PersonID) REFERENCES Person(PersonID)

ALTER TABLE Concert
	ADD FOREIGN KEY (VenueID) REFERENCES Venue(VenueID)

ALTER TABLE Concert
	ADD FOREIGN KEY (AgeGroupID) REFERENCES AgeGroup(AgeGroupID)

ALTER TABLE Concert
	ADD FOREIGN KEY (ArtistID) REFERENCES Artist(ArtistID)

-- Artist Table
ALTER TABLE Artist
	ADD FOREIGN KEY (GenreID) REFERENCES Genre(GenreID)

-- Data Integrity Rules

ALTER TABLE Person
	ADD UNIQUE (Email)

ALTER TABLE Person
	ADD CONSTRAINT Person_FirstName_MinLength CHECK ( LEN(FirstName) >= 2 )

ALTER TABLE Person
	ADD CONSTRAINT Person_LastName_MinLength CHECK ( LEN(LastName) >= 2 )

ALTER TABLE Concert
	ADD CONSTRAINT Concert_TicketPrice_MinLength CHECK ( TicketPrice >= 25 )
GO

Section #2: Populating Lookup Data

Adding genres to the Genre table

INSERT INTO Genre (Genre)
Values ('Pop'), ('Rock'), ('Rap'), ('Country'), ('Folk'), ('Industrial'), ('Bluegrass'), ('Salsa'), ('Reggae');


Adding age groups to the AgeGroup table

INSERT INTO AgeGroup (AgeGroup)
VALUES 
('All Ages'), 
('Youth (13+)'), 
('Adult (18+)');

Adding venues to the Venue table

INSERT INTO Venue (Venue)
VALUES 
('Center in the Square'), 
('Exhibition Place'), 
('Velvet Underground'), 
('The Opera House'), 
('Scotiabank Arena'), 
('Rogers Centre');


Section #3: Populating Artists and People

SELECT * FROM Genre

Creating the AddArtist stored procedure

CREATE PROCEDURE AddArtist_AFadoju_4218
@Artist VARCHAR(100),
@GenreName VARCHAR(50),
@CrewMembers INT

AS
BEGIN
DECLARE @GenreID INT;
BEGIN TRY
BEGIN TRANSACTION;
        
SELECT @GenreID = GenreID FROM Genre WHERE @GenreName = @GenreName;
        
IF @GenreID IS NULL
 
 BEGIN
 RAISERROR('Genre not found', 16, 1);
 RETURN;
 END
        
 INSERT INTO Artist (Artist, GenreID, CrewMembers)
 VALUES (@Artist, @GenreID, @CrewMembers);
        
 COMMIT TRANSACTION;
 END TRY
 BEGIN CATCH
 ROLLBACK TRANSACTION;
 END CATCH
END


Add Artists Using AddArtist

EXEC AddArtist_AFadoju_4218'Harry Styles', 'Pop', 15;
EXEC AddArtist_AFadoju_4218'Neil Young', 'Folk', 8;
EXEC AddArtist_AFadoju_4218'K-OS', 'Rap', 15;
EXEC AddArtist_AFadoju_4218'Nine Inch Nails', 'Industrial', 20;
EXEC AddArtist_AFadoju_4218'Ed Sheeran', 'Pop', 25;
EXEC AddArtist_AFadoju_4218'Outkast', 'Rap', 18;
EXEC AddArtist_AFadoju_4218'Justin Bieber', 'Pop', 38;
EXEC AddArtist_AFadoju_4218'Drake', 'Rap', 22;
EXEC AddArtist_AFadoju_4218'Cardi B', 'Rap', 20;
EXEC AddArtist_AFadoju_4218'Eminem', 'Rap', 27;
EXEC AddArtist_AFadoju_4218'Pharrell Williams', 'Pop', 19;
EXEC AddArtist_AFadoju_4218'Megan Thee Stallion', 'Rap', 24;
EXEC AddArtist_AFadoju_4218'Doja Cat', 'Rap', 20;


Step 2: Creating Stored Procedure AddPerson

ALTER PROCEDURE AddPerson_AFadoju_4218
@FirstName NVARCHAR(50),
@LastName NVARCHAR(50),
@DOB DATE,
@Artist NVARCHAR(50),
@Genre NVARCHAR(50),
@PhoneNumber NVARCHAR,
@Email NVARCHAR(100)

AS
BEGIN

DECLARE @ArtistID INT, @GenreID INT;

BEGIN TRY
BEGIN TRANSACTION;

SELECT @ArtistID = ArtistID FROM Artist WHERE Artist = @Artist;
SELECT @GenreID = GenreID FROM Genre WHERE Genre = @Genre;
       
INSERT INTO Person (FirstName, LastName, DOB, FavouriteArtistID, FavouriteGenreID, PhoneNumber, Email)
VALUES (@FirstName, @LastName, @DOB, @ArtistID, @GenreID, @PhoneNumber, @Email);

COMMIT TRANSACTION;
END TRY
BEGIN CATCH
ROLLBACK TRANSACTION;
END CATCH
END

Add each person using the stored procedure

EXEC AddPerson_AFadoju_4218 'Robert', 'Smith', '2000-09-09', 'Harry Styles', 'Pop', '123-456-7890', 'robert.smith@example.com';
EXEC AddPerson_AFadoju_4218 'Jane', 'Tomas', '1967-01-02', 'Neil Young', 'Folk', '123-456-7891', 'jane.tomas@example.com';
EXEC AddPerson_AFadoju_4218 'Hardik', 'Singh', '1999-04-26', 'K-OS', 'Rap', '123-456-7892', 'hardik.singh@example.com';
EXEC AddPerson_AFadoju_4218 'Cameron', 'Ronald', '1985-06-09', 'Nine Inch Nails', 'Industrial', '123-456-7893', 'cameron.ronald@example.com';
EXEC AddPerson_AFadoju_4218 'Richard', 'Richardson', '1978-10-05', 'Ed Sheeran', 'Pop', '123-456-7894', 'richard.richardson@example.com';
EXEC AddPerson_AFadoju_4218 'Jennifer', 'Spenz', '1989-12-12', 'Outkast', 'Rap', '123-456-7895', 'jennifer.spenz@example.com';
GO

Section #4: Populating Concerts

Create Stored Procedure AddConcert:

Alter PROCEDURE ADDConcert_AFadoju_4218
@Venue VARCHAR(255),
    @TicketPrice DECIMAL(5,1),
    @ConcertDateAndTime DATETIME,
    @AgeGroup VARCHAR(50),
    @Email VARCHAR(255),
    @Artist VARCHAR(255)
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @VenueID INT, @AgeGroupID INT, @PersonID INT, @ArtistID INT;

        SELECT @VenueID = VenueID FROM Venue WHERE Venue = @Venue;
        SELECT @AgeGroupID = AgeGroupID FROM AgeGroup WHERE AgeGroup = @AgeGroup;
        SELECT @PersonID = PersonID FROM Person WHERE Email = @Email;
        SELECT @ArtistID = ArtistID FROM Artist WHERE Artist = @Artist;

        IF @VenueID IS NULL
        BEGIN
            RAISERROR('Venue not found', 16, 1);
            RETURN;
        END

        IF @AgeGroupID IS NULL
        BEGIN
            RAISERROR('AgeGroup not found', 16, 1);
            RETURN;
        END

        IF @PersonID IS NULL
        BEGIN
            RAISERROR('Person not found', 16, 1);
            RETURN;
        END

        IF @ArtistID IS NULL
        BEGIN
            RAISERROR('Artist not found', 16, 1);
            RETURN;
        END

        INSERT INTO Concert (VenueID, TicketPrice, ConcertDateAndTime, AgeGroupID, PersonID, ArtistID)
        VALUES (@VenueID, @TicketPrice, @ConcertDateAndTime, @AgeGroupID, @PersonID, @ArtistID);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        DECLARE @ErrorMessage NVARCHAR(4000), @ErrorSeverity INT, @ErrorState INT;
        SELECT @ErrorMessage = ERROR_MESSAGE(), @ErrorSeverity = ERROR_SEVERITY(), @ErrorState = ERROR_STATE();
        RAISERROR(@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END

Add concerts using the stored procedure

EXEC ADDConcert_AFadoju_4218
    @Venue = 'Madison Square Garden',
    @TicketPrice = 120.0,
    @ConcertDateAndTime = '2024-07-15 20:00:00',
    @AgeGroup = 'All Ages',
    @Email = 'john.doe@example.com',
    @Artist = 'The Rolling Stones';

EXEC ADDConcert_AFadoju_4218
    @Venue = 'Red Rocks Amphitheatre',
    @TicketPrice = 80.0,
    @ConcertDateAndTime = '2024-08-10 19:30:00',
    @AgeGroup = '18+',
    @Email = 'jane.smith@example.com',
    @Artist = 'Imagine Dragons';

EXEC ADDConcert_AFadoju_4218
    @Venue = 'Sydney Opera House',
    @TicketPrice = 150.0,
    @ConcertDateAndTime = '2024-09-05 21:00:00',
    @AgeGroup = 'All Ages',
    @Email = 'emma.jones@example.com',
    @Artist = 'Adele';



Add concerts using the stored procedure

EXEC ADDConcert_AFadoju_4218
    @Venue = 'Center in the Square',
    @TicketPrice = 75.00,
    @ConcertDateAndTime = '2024-07-01 19:00:00',  
    @AgeGroup = 'All Ages',
    @Email = 'robert.smith@example.com',
    @Artist = 'Harry Styles';

EXEC ADDConcert_AFadoju_4218
    @Venue = 'Exhibition Place',
    @TicketPrice = 120.00,
    @ConcertDateAndTime = '2024-08-15 20:00:00',  
    @AgeGroup = 'Adult (18+)',
    @Email = 'jane.tomas@example.com',
    @Artist = 'Neil Young';

EXEC ADDConcert_AFadoju_4218
    @Venue = 'Velvet Underground',
    @TicketPrice = 55.00,
    @ConcertDateAndTime = '2024-09-20 21:00:00',  
    @AgeGroup = 'Youth (13+)',
    @Email = 'hardik.singh@example.com',
    @Artist = 'K-OS';

Section #5: Making Changes

Task 1: Update the Nine Inch Nails concert price to 120

UPDATE Concert
SET TicketPrice = 120
WHERE ConcertID = (SELECT ConcertID FROM Concert WHERE ArtistID = (SELECT ArtistID FROM Artist WHERE Artist = 'Nine Inch Nails'))

UPDATE Concert
SET TicketPrice = 120
WHERE ArtistID = (SELECT ArtistID FROM Artist WHERE Artist = 'Nine Inch Nails');

INSERT INTO Concert (VenueID, TicketPrice, ConcertDateAndTime, AgeGroupID, PersonID, ArtistID)
VALUES (4, 100.00, '2024-10-31 20:00:00', 3, 4, 4);

Task 2 Remove Jane Tomas from the Person table:


BEGIN TRANSACTION;
DECLARE @PersonID INT;

SELECT @PersonID = PersonID FROM Person WHERE FirstName = 'Jane' AND LastName = 'Tomas';


IF @PersonID IS NOT NULL

BEGIN
DELETE FROM Concert WHERE PersonID = @PersonID;

DELETE FROM Person WHERE PersonID = @PersonID;

COMMIT TRANSACTION;
PRINT 'Jane Tomas and related records deleted successfully';
END


Task 3 change Pharrell Williams genre to Rap

UPDATE Artist
SET GenreID = (SELECT GenreID FROM Genre WHERE Genre = 'Rap')
WHERE Artist = 'Pharrell Williams';

Select * from Genre





