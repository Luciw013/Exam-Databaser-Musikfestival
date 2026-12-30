USE Examination_Festival;
GO

/*INSERT INTO Genre (GenreId, GenreName) VALUES 
('Rock'),
('Svensk pop'),
('Metal'),
('Schlager'),
*/


INSERT INTO Artist (ArtistName, ArtistCountry)
VALUES 
    ('The Northern Lights', 'Sverige'),
    ('Electric Pulse', 'Tyskland'),
    ('Velvet Echo', 'Storbritannien'),
    ('Midnight Sun', 'Norge');

INSERT INTO Guest (GuestName, GuestEmail, GuestPhone)
VALUES 
    ('Anna Andersson', 'anna@exempel.se', '070-1112233'),
    ('Erik Svensson', 'erik@exempel.se', '070-2223344'),
    ('Sara Lindqvist', 'sara@exempel.se', '070-3334455');

INSERT INTO TicketType (TypeName, TypeOriginalPrice, TypeInitialStock, TypeValidFor)
VALUES 
    ('Endagsbiljett Fredag', 895.00, 500, '2026-07-10'),
    ('Endagsbiljett Lördag', 995.00, 500, '2026-07-11'),
    ('VIP Helgpass', 2495.00, 100, '2026-07-10');

INSERT INTO Staff (StaffName, StaffPhone)
VALUES 
    ('', '073-4445566'),
    ('', '073-5556677'),
    (
    ('Kalle Holm', '073-6667788');

INSERT INTO Stage (StageName, MaxCapacity)
VALUES 
    ('Scen A', 1000),
    ('Scen B', 1000),
    ('Scen C', 1000),
    ('Scen D', 1000),
    ('Scen E', 1000);

