USE master;
GO

IF NOT EXISTS 
(
	SELECT name
	FROM sys.databases
	WHERE name = 'Examination_Festival'
)

BEGIN
	CREATE DATABASE Examination_Festival;
END;

USE Examination_Festival;
GO

-- Creating tables.
CREATE TABLE Genre 
(
	GenreId INT PRIMARY KEY IDENTITY(1,1),
	GenreName NVARCHAR(80) NOT NULL	
);

CREATE TABLE Artist 
(
	ArtistId INT PRIMARY KEY IDENTITY(1,1),
	ArtistName NVARCHAR(80) NOT NULL,
	ArtistCountry NVARCHAR(80)
);

--junction-table Artist + Genre.
CREATE TABLE ArtistGenre 
(
	ArtistId INT,
	GenreId INT,
	PRIMARY KEY (ArtistId, GenreId), /* skapar CK (composite key)*/
	FOREIGN KEY (ArtistId) REFERENCES Artist(ArtistId),
    FOREIGN KEY (GenreId) REFERENCES Genre(GenreId)
);

CREATE TABLE Guest 
(
	GuestId INT PRIMARY KEY IDENTITY(1,1),
	GuestName NVARCHAR(80) NOT NULL,
	GuestEmail NVARCHAR(80),
	GuestPhone NVARCHAR(16)
);

CREATE TABLE Purchase 
(
	PurchaseId INT PRIMARY KEY IDENTITY(1,1),
	PurchaseDate DATETIME2 NOT NULL,
	PurchaseTotalSum DECIMAL(10,2)
);

CREATE TABLE TicketType
(
	TypeId INT PRIMARY KEY IDENTITY(1,1),
	TypeName NVARCHAR (10),
	TypeOriginalPrice DECIMAL(10,2),
	TypeInitialStock INT,
	TypeValidFor DATE
);

CREATE TABLE Ticket
(
	TicketId INT PRIMARY KEY IDENTITY(1,1),
	PurchaseId INT,
	TypeId INT,
	TicketPrice DECIMAL(10,2),
	ScanCode UNIQUEIDENTIFIER DEFAULT NEWID(),
	ScanTime TIMESTAMP NULL
);