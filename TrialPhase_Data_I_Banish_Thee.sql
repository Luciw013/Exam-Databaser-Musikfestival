USE Examination_Festival;
GO
-- raderar testdata + nollar id-räknare där sånna finns.
USE Examination_Festival;
GO

DELETE FROM StaffWorkshift;
DELETE FROM Ticket;
DELETE FROM Performance;
DELETE FROM ArtistGenre;
DELETE FROM Workshift;
DELETE FROM Purchase;
DELETE FROM Stage;
DELETE FROM Staff;
DELETE FROM TicketType;
DELETE FROM Guest;
DELETE FROM Artist;
DELETE FROM Genre;

DBCC CHECKIDENT ('Ticket', RESEED, 0);
DBCC CHECKIDENT ('Performance', RESEED, 0);
DBCC CHECKIDENT ('Workshift', RESEED, 0);
DBCC CHECKIDENT ('Purchase', RESEED, 0);
DBCC CHECKIDENT ('Stage', RESEED, 0);
DBCC CHECKIDENT ('Staff', RESEED, 0);
DBCC CHECKIDENT ('TicketType', RESEED, 0);
DBCC CHECKIDENT ('Guest', RESEED, 0);
DBCC CHECKIDENT ('Artist', RESEED, 0);
DBCC CHECKIDENT ('Genre', RESEED, 0);
GO

-- Raderar HELA tabeller (inkl testdata)
DROP TABLE IF EXISTS Performance;
DROP TABLE IF EXISTS StaffWorkshift;
DROP TABLE IF EXISTS Workshift;
DROP TABLE IF EXISTS Ticket;
DROP TABLE IF EXISTS ArtistGenre;
DROP TABLE IF EXISTS Stage;
DROP TABLE IF EXISTS Staff;
DROP TABLE IF EXISTS TicketType;
DROP TABLE IF EXISTS Purchase;
DROP TABLE IF EXISTS Guest;
DROP TABLE IF EXISTS Artist;
DROP TABLE IF EXISTS Genre;
GO

