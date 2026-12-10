NACHO AVERAGE TACO - WEBSITE
============================
Kevin, april 2011 (bijgewerkt 2013, 2016, 2019)

Taal: VB.NET (ASP.NET WebForms, website-project, geen .sln nodig)
Openen in Visual Studio 2008: File > Open Web Site > deze map

ZETTEN OP DE SERVER
- Alles kopieren naar C:\inetpub\wwwroot\nacho op de server in de kelder
- IIS herstarten (NIET de server herstarten!!! dan komt de RAID niet meer terug)
- Database: SQL Server Express, backup script staat in de map db (vragen aan Kevin)
- Paswoord van de server: zie post-it

NACHOLOGIC.DLL (in de map Bin)
- Prijzen en kortingen zitten sinds 2016 in een aparte dll, dat is professioneler
  en dan kan Sammy er niet aan
- De broncode staat op mijn laptop (map Projecten\NachoLogic)
- NIET VERWIJDEREN, anders werkt het menu niet meer
- Nieuwe vaste klant? Nummer toevoegen in NachoLogic en opnieuw builden
  (vragen aan Kevin)

ADMIN
- /Admin_Oud.aspx, paswoord taco123
- of /Admin_Oud.aspx?pw=taco123

PRIJZEN
- prijzen staan in centen zonder btw in de database
- aanpassen via de admin, of direct in de database (veiliger)

DINGEN DIE NOG MOETEN
- allergenen op het menu zetten? (vraag Sammy)
- andere categorie links ook SEO-vriendelijk maken (zoals desserts)
- foto's van de producten terugzetten (weg sinds de verhuis van 2019)
- facebook like knop
- flash speler werkt niet meer in Chrome???
- handleiding voor Chantal bijwerken
- de site ligt soms plat op vrijdagavond, waarschijnlijk te veel bezoekers. Grotere server?

BEKENDE PROBLEMEN
- Op vrijdag soms "ExecuteReader requires an open and available Connection".
  Oplossing: IIS herstarten.
- Desserts pagina geeft soms een fout. Kijk ik nog naar.
- Homepage is traag, zal de server zijn.
