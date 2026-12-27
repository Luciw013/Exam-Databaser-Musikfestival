### **Skript-körordning**

**INSERT**

### 

### 

### **ER-diagram**



##### Ändringar efter feedback:

1. Ändrat attribut PurchasePrice till PurchaseTotalSum - för tydligare separation av biljettpris vid köptillfälle och aktuella priser (TicketPrice) + möjliggöra prisuträkning enligt uppgiftskrav.
2. Tabell Country ersatt med kopplingstabell ArtistGenre, så att samma artist kan kopplas till flera genrer - enligt uppgiftskrav.
3. Country lagt som attribut i Artist-tabell.
4. Rättat till en felvänd relations-linje.



### **Reflektion**

* INSERT: kring krav/risk/förbättringsmöjligheter, resultat.
* INSERT: Minst 1 designval som kan förbättra t.ex säkerhet/prestanda/dataintegritet, och vad du skulle förändra/förbättra.

&#x09;	tex: Aktuell lösning tillåter bara 1 skanning per biljett + minimal logg av skanningshistorik. Om en biljett ska gå att skanna x flera bör man ha nytt entity med logg av skanningshistorik



Shift bör kunna kopplas till annat än scener. Kan lösas med en tabell "Location" + kopplingstabell "ShiftLocation" 

