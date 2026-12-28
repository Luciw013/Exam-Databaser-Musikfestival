### **Skript-körordning**

**INSERT**

### 

### 

### **ER-diagram**



##### Ändringar gjorda efter feedback:

1. Ändrat attribut PurchasePrice till PurchaseTotalSum för tydligare separation av biljettpris vid köptillfälle och aktuella priser (TicketPrice) + möjliggöra prisuträkning enligt uppgiftskrav.
2. Tabell Country ersatt med kopplingstabell ArtistGenre, så att samma artist kan kopplas till flera genrer (enligt uppgiftskrav).
3. Country lagt som attribut i Artist-tabell.
4. Rättat till en felvänd relations-linje.



##### Ändringar gjorda under skript-skrivande:

1. Specificerat maxlängd för datatyper NVARCHAR, DECIMAL och IDENTITY.
2. Bytt datatyp på ScanTime från TIMESTAMP till DATETIME2, 
3. Ändrat namn Shift till Workshift för ökad tydlighet + undvika ev problem med reserverat ord.



### **Reflektion (insert:** kring krav/risk resultat.

**Möjliga förbättringar:**

&#x20;

* Aktuell lösning tillåter bara 1 skanning per biljett + minimal logg av skanningshistorik. Om en biljett ska gå att skanna flera gånger bör man ha ny tabell mför skanningshistorik.
* Workshift borde gå att koppla till annat än scener. Kan t.ex lösas med en tabell "Location" + kopplingstabell "WorkshiftLocation", så att arbetspass kan kopplas till annat än scen-områden.
* Bättre anpassad maxlängd på NVARCHAR-strängar, för att (om än minimalt) öka dataintegritet, motverka lagring av onödigt mycket /för lite data.

