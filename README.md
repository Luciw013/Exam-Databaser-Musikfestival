### **Skript-körordning**

**Föreslår följande körordning:**

1. Create.sql
2. Seed.sql
3. queries
4. security (som skapar användare, användarroller + behörigheter etc)



### **Säkerhet**

### 

### 

### **ER-diagram**



###### Ändringar gjorda efter feedback:

1. Ändrat attribut PurchasePrice till PurchaseTotalSum för tydligare separation av biljettpris vid köptillfälle och aktuella priser (TicketPrice) + möjliggöra prisuträkning enligt uppgiftskrav.
2. Tabell Country ersatt med kopplingstabell ArtistGenre, så att samma artist kan kopplas till flera genrer (enligt uppgiftskrav).
3. Country lagt som attribut i Artist-tabell.
4. Rättat till en felvänd relations-linje.



###### Ändringar gjorda under skript-skrivande:

1. Specificerat maxlängd för datatyper NVARCHAR, DECIMAL och IDENTITY (för att undvika felaktig default-begränsning)
2. Bytt datatyp på ScanTime från TIMESTAMP till DATETIME2. Timestamp-datatypen i SQL Server verkar vara någon typ av versionshanterings-grej jag inte riktigt förstår + den verkar vara påväg att "försvinna" Det kändes enklare att använda DATETIME2 och ge den NULL-värde fram tills skanning sker och använda "WHERE ScanTime IS NULL" för att hitta oskannade biljetter.
3. Ändrat namn Shift till Workshift för ökad tydlighet + undvika ev problem med reserverat ord.



### **Reflektion**

###### **Förbättrings-potential**

&#x20;

* Aktuell lösning tillåter bara 1 skanning per biljett + minimal logg av skanningshistorik. Om en biljett ska gå att skanna flera gånger bör man ha ny tabell mför skanningshistorik.
* Workshift borde gå att koppla till annat än scener. Kan t.ex lösas med en tabell "Location" + kopplingstabell "WorkshiftLocation", så att arbetspass kan kopplas till annat än scen-områden.
* Bättre anpassad maxlängd på NVARCHAR-strängar, för att (om än minimalt) öka dataintegritet, motverka lagring av onödigt mycket /för lite data.



###### Egen-orsakade brister i koden.

* Populering av junction-tables borde gjorts på samma sätt för alla junction-tables för att göra koden mer enhetlig, strukturerad och bättre lämpad för samarbete med andra programmerare. 
* Kommentarer borde skrivits på samma språk i alla skript-filer. 

