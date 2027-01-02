USE DATABASE Examination_Festival

--spelschema för lördag, ordnat efter starttid + visar artistnamn





--artister som spelar fler än 1 gång under festivalen


--antalet sålda och osålda biljetter av varje typ



--antal sålda men ej skannade biljetter


--total intäkt per biljetttyp


--Svenska pop-artister


--var och när volontärerna arbetar (Scennamn, start- och sluttid, volontär-namn)
SELECT 
w.WorkshiftId,
CAST(w.StartTime AS TIME(0)) AS StartTime, --visar klockslag utan onödiga decimaler, utan att radera datan från databasen.
CAST(w.EndTime AS TIME(0))AS EndTime,
w.StageId,
s.StaffName
FROM Workshift w
INNER JOIN StaffWorkshift sw ON w.WorkshiftId = sw.WorkshiftId
INNER JOIN Staff s ON sw.StaffId = s.StaffId
ORDER BY w.StartTime, s.StaffName;

--Scener utan framträdanden på Söndag


-- Gör en Update

-- Gör en Delete

-- Gör en Insert




