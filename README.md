### **Skript-körordning**

**INSERT**

### 

### 

### **ER-diagram**



##### Ändringar gjorda efter feedback:

1. Ändrat attribut PurchasePrice till PurchaseTotalSum - för tydligare separation av biljettpris vid köptillfälle och aktuella priser (TicketPrice) + möjliggöra prisuträkning enligt uppgiftskrav.
2. Tabell Country ersatt med kopplingstabell ArtistGenre, så att samma artist kan kopplas till flera genrer - enligt uppgiftskrav.
3. Country lagt som attribut i Artist-tabell.
4. Rättat till en felvänd relations-linje.



##### Ändringar gjorda under databas-bygge:

1. Specificerat begränsningar för datatyper NVARCHAR, DECIMAL och IDENTITY.
2. 



### **Reflektion (insert:** kring krav/risk resultat.

**Möjliga förbättringar:**

&#x20;

* Aktuell lösning tillåter bara 1 skanning per biljett + minimal logg av skanningshistorik. Om en biljett ska gå att skanna x flera bör man ha nytt entity med logg av skanningshistorik
* Shift borde gå att koppla till annat än scener. Kan t.ex lösas med en tabell "Location" + kopplingstabell "ShiftLocation", så att volontär-arbetspass kan ske på andra platser I festivalområdet.
* Noggrannare anpassad begränsning av maxlängd på NVARCHAR-strängar, 

