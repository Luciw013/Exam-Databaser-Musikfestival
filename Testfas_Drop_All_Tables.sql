USE Examination_Festival;
GO

-- 1. Radera tabeller med Foreign Keys först
DROP TABLE IF EXISTS Performance;
DROP TABLE IF EXISTS StaffWorkshift;
DROP TABLE IF EXISTS Workshift;
DROP TABLE IF EXISTS Ticket;
DROP TABLE IF EXISTS ArtistGenre;

-- 2. Radera grundtabellerna sist
DROP TABLE IF EXISTS Stage;
DROP TABLE IF EXISTS Staff;
DROP TABLE IF EXISTS TicketType;
DROP TABLE IF EXISTS Purchase;
DROP TABLE IF EXISTS Guest;
DROP TABLE IF EXISTS Artist;
DROP TABLE IF EXISTS Genre;
GO