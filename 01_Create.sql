 USE master;
 GO

-- force-closing all (previous?) connections, which fixed problem with dropping old database + tables.
 IF EXISTS (SELECT name FROM sys.databases WHERE name = N'Examination_Festival')
 BEGIN
    ALTER DATABASE Examination_Festival SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Examination_Festival;
 END

 DROP DATABASE IF EXISTS Examination_Festival;
 GO

-- creating new database parent-tables/tables without FKs.
CREATE DATABASE Examination_Festival;
GO

USE Examination_Festival;
GO

CREATE TABLE Genre 
(
	GenreId INT PRIMARY KEY IDENTITY(1,1),
	GenreName NVARCHAR(80) NOT NULL	
);

CREATE TABLE Artist 
(
	ArtistId INT PRIMARY KEY IDENTITY(1,1),
	ArtistName NVARCHAR(100) NOT NULL,
	ArtistCountry NVARCHAR(80)
);

--junction-table Artist + Genre.
CREATE TABLE ArtistGenre 
(
	ArtistId INT FOREIGN KEY REFERENCES Artist(ArtistId),
	GenreId INT FOREIGN KEY REFERENCES Genre(GenreId),
	PRIMARY KEY (ArtistId, GenreId), /* composite key) */  
);

CREATE TABLE Guest 
(
	GuestId INT PRIMARY KEY IDENTITY(1,1),
	GuestName NVARCHAR(100) NOT NULL,
	GuestEmail NVARCHAR(300),
	GuestPhone NVARCHAR(30)
);

-- junction-table Purchase + Guest
CREATE TABLE Purchase 
(
	PurchaseId INT PRIMARY KEY IDENTITY(1,1),
	GuestId INT FOREIGN KEY REFERENCES Guest(GuestId),
	PurchaseDate DATETIME2 NOT NULL,
	PurchaseTotalSum DECIMAL(10,2) 
	CONSTRAINT CK_PurchaseTotalSum_PositiveAmount CHECK (PurchaseTotalSum > 0)
);

CREATE TABLE TicketType
(
	TypeId INT PRIMARY KEY IDENTITY(1,1),
	TypeName NVARCHAR(50),
	TypeOriginalPrice DECIMAL(10,2),
	TypeInitialStock INT,
	TypeValidFor DATE NOT NULL
);

-- junction-table Ticket (incl TicketType) + Purchase
CREATE TABLE Ticket
(
	TicketId INT PRIMARY KEY IDENTITY(1,1),
	PurchaseId INT FOREIGN KEY REFERENCES Purchase(PurchaseId),
	TypeId INT FOREIGN KEY REFERENCES TicketType(TypeId),
	TicketPrice DECIMAL(10,2),
	ScanCode UNIQUEIDENTIFIER DEFAULT NEWID(),
	ScanTime DATETIME2 NULL -- är NULL tills biljetten skannats.
);

CREATE TABLE Staff
(
	StaffId INT PRIMARY KEY IDENTITY(1,1),
	StaffName NVARCHAR(100),
	StaffPhone NVARCHAR(30)	
);

CREATE TABLE Stage
(
	StageId INT PRIMARY KEY IDENTITY(1,1),
	StageName NVARCHAR(80),
	MaxCapacity INT
);

CREATE TABLE Workshift
(
	WorkshiftId INT PRIMARY KEY IDENTITY(1,1),
	StartTime DATETIME2,
	EndTime DATETIME2,
	StageId INT FOREIGN KEY REFERENCES Stage(StageId),
	CONSTRAINT CK_Workshift_EndTimeAfterStartTime CHECK (EndTime > StartTime) -- Workshift can't end before it starts
);

CREATE TABLE StaffWorkshift 
(
	StaffId INT FOREIGN KEY REFERENCES Staff(StaffId),
	WorkshiftId INT FOREIGN KEY REFERENCES Workshift(WorkshiftId),
	PRIMARY KEY (StaffId, WorkshiftId), /* composite key */
);

CREATE TABLE Performance
(
	PerformanceId INT PRIMARY KEY IDENTITY(1,1),
	PerformanceDate DATE,
	PerformanceStartTime DATETIME2,
	PerformanceEndTime DATETIME2,
	ArtistId INT FOREIGN KEY REFERENCES Artist(ArtistId),
	StageId INT FOREIGN KEY REFERENCES Stage(StageId)
);