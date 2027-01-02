USE Examination_Festival;
GO

--Populating parent-tables/reference-tables
INSERT INTO Genre (GenreName) VALUES 
('Rock'),
('Pop'),
('Alt-rock'),
('Power-metal'),
('Nu-metal'),
('Death-metal');

INSERT INTO Artist (ArtistName, ArtistCountry) VALUES 
    ('FLOATwood Mac', 'Storbritannien'),
    ('LINQin Park', 'USA'),
    ('SATAton', 'Sverige'),
    ('CHARola', 'Sverige'),
    ('Panic! At the KERNEL', 'USA'),
    ('Children of BOOLdom','Finland');
 
INSERT INTO Guest (GuestName, GuestEmail, GuestPhone) VALUES 
    ('Anna Andersson', 'anna@exempel.se', '070-1112233'),
    ('Erik Svensson', 'erik@exempel.se', '070-2223344'),
    ('Sara Lindqvist', 'sara@exempel.se', '070-3334455'),
    ('Christer Lorenius', 'chrille@exempel.se','070-4446677'), 
    ('Urban Söderström', 'urban@exempel.se','070-8887755'); 

INSERT INTO TicketType (TypeName, TypeOriginalPrice, TypeInitialStock, TypeValidFor) VALUES 
    ('Biljett Fredag', 100.00, 500, '2026-07-10'),
    ('Biljett Lördag', 100.00, 500, '2026-07-11'),
    ('Biljett Söndag', 100.00, 500, '2026-07-12'),
    ('Biljett Alla dagar', 1000.00, 100, '2026-07-10');

INSERT INTO Staff (StaffName, StaffPhone) VALUES 
    ('Agentus Smith','073-4445566'),
    ('Hal Davenport','073-5556677'),
    ('Glados Copeland','075-1118833'),
    ('Viki Lanning', '078-4440099'),
    ('Örjan Jönsson','073-6667788');

INSERT INTO Stage (StageName, MaxCapacity) VALUES 
    ('Scen A', 1000),
    ('Scen B', 1000),
    ('Scen C', 1000),
    ('Scen D', 1000),
    ('Scen E', 1000);

INSERT INTO Workshift (StartTime, EndTime, StageId)
VALUES 
    ('2026-07-10 08:00:00', '2026-07-10 16:00:00', 1),
    ('2026-07-10 15:30:00', '2026-07-10 23:30:00', 2),
    ('2026-07-11 09:00:00', '2026-07-11 17:00:00', 3),
    ('2026-07-11 16:30:00', '2026-07-11 23:59:00', 4), 
    ('2026-07-12 10:00:00', '2026-07-12 18:00:00', 5);

-- junction-tables

-- gort såhär för att slippa leta upp id-nr för att säkerställa att artister matchas till rätt genre.
INSERT INTO ArtistGenre (ArtistId, GenreId)
SELECT a.ArtistId, g.GenreId
FROM (VALUES
    ('FLOATwood Mac', 'Rock'),
    ('LINQin Park', 'Alt-rock'),
    ('LINQin Park','Nu-metal'),
    ('SATAton', 'Power-metal'),
    ('CHARola', 'Pop'),
    ('Panic! At the KERNEL', 'Pop'),
    ('Children of BOOLdom','Death-metal')
) AS v(ArtistName, GenreName)
JOIN Artist a ON a.ArtistName = v.ArtistName
JOIN Genre g ON g.GenreName = v.GenreName;

INSERT INTO Purchase (GuestId, PurchaseDate, PurchaseTotalSum)
SELECT g.GuestId, v.PurchaseDate, v.TotalSum
FROM (VALUES
    (1, '2026-06-01', 100),
    (2, '2026-06-02', 100),
    (3, '2026-06-03', 1000),
    (4, '2026-06-04', 1000),
    (5, '2026-06-04', 1000)
) AS v(GuestId, PurchaseDate, TotalSum)
JOIN Guest g ON g.GuestId = v.GuestId;

INSERT INTO Ticket (PurchaseId, TypeId, TicketPrice)
SELECT m.PurchaseId, t.TypeId, TicketPrice
FROM (VALUES
    (1, 'Biljett Fredag', 100.00),
    (1, 'Biljett Lördag', 100.00),
    (2, 'Biljett Söndag', 100.00),
    (3, 'Biljett Alla dagar', 1000.00)
) AS m(PurchaseId, TypeName, TicketPrice)
JOIN TicketType t ON t.TypeName = m.TypeName;

-- vore bättre att populera alla junction-tables på samma sätt för enhetlighet och tydlighetens skull, har dock ont om tid nu. 
INSERT INTO StaffWorkshift (StaffId, WorkshiftId)
VALUES 
    (1, 1),
    (2, 1),
    (3, 2),
    (4, 2),
    (5, 2),
    (1, 3),
    (5, 3),
    (2, 4),
    (3, 4),
    (4, 4),
    (1, 5),
    (3, 5),
    (5, 5);

--INSERT INTO Performance (Date, StartTime, EndTime)
--SELECT m.PurchaseId, t.TypeId, TicketPrice
--FROM (VALUES
--    (1, 'Biljett Fredag', 100.00),
--    (1, 'Biljett Lördag', 100.00),
--    (2, 'Biljett Söndag', 100.00),
--    (3, 'Biljett Alla dagar', 1000.00)
--) AS m(PurchaseId, TypeName, TicketPrice)
--JOIN TicketType t ON t.TypeName = m.TypeName;
