-- =============================================
-- NachoDB backup
-- script gemaakt door Kevin op 14/03/2019 voor de verhuis naar de nieuwe server
-- (nieuwe server = de oude server, maar met meer RAM)
-- data opnieuw geexporteerd in oktober 2026 (Chantal, met de hulp van een klant die "iets met computers" doet)
-- SQL Server 2008 Express
-- NIET UITVOEREN OP PRODUCTIE!!! (of toch wel, als de db weg is)

USE [master]
GO
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'NachoDB')
    CREATE DATABASE [NachoDB]
GO
USE [NachoDB]
GO

-- -------------------------------------------------
-- Categorieen
-- 2 = Nacho's, verwijderd in 2014 want Memo maakt geen nacho's meer
-- (ja ik weet het, met een naam als Nacho Average Taco)
-- -------------------------------------------------
CREATE TABLE [dbo].[Categorie](
    [Id] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Naam] [nvarchar](50) NULL,
    [Volgorde] [int] NULL
)
GO
SET IDENTITY_INSERT [dbo].[Categorie] ON
INSERT [dbo].[Categorie] ([Id],[Naam],[Volgorde]) VALUES (1, N'Taco''s', 1)
INSERT [dbo].[Categorie] ([Id],[Naam],[Volgorde]) VALUES (3, N'Burrito''s', 3)
INSERT [dbo].[Categorie] ([Id],[Naam],[Volgorde]) VALUES (4, N'Dessert''s', 5)
INSERT [dbo].[Categorie] ([Id],[Naam],[Volgorde]) VALUES (5, N'Dranken', 6)
INSERT [dbo].[Categorie] ([Id],[Naam],[Volgorde]) VALUES (6, N'Quesadilla''s', 2)
SET IDENTITY_INSERT [dbo].[Categorie] OFF
GO

-- -------------------------------------------------
-- Producten
-- PrijsCentExcl = prijs in CENTEN, ZONDER btw (btw wordt erbij gedaan in de code)
-- Actief = 0 als Memo iets van de kaart haalt
-- Allergenen = vrij tekstveld, Chantal vult dat aan
-- -------------------------------------------------
CREATE TABLE [dbo].[Product](
    [Id] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [CategorieId] [int] NULL,
    [Naam] [nvarchar](100) NULL,
    [Omschrijving] [nvarchar](500) NULL,
    [PrijsCentExcl] [int] NULL,
    [Allergenen] [nvarchar](200) NULL,
    [Foto] [nvarchar](200) NULL,
    [Pikant] [int] NULL,          -- 0 tot 3 pepertjes
    [Actief] [bit] NULL,
    [Volgorde] [int] NULL,
    [LaatstGewijzigd] [datetime] NULL
)
GO
SET IDENTITY_INSERT [dbo].[Product] ON
-- Taco's
INSERT [dbo].[Product] VALUES (1, 1, N'Taco al pastor (3 st.)', N'Varkensvlees gemarineerd in achiote, met ananas, ui en koriander', 755, N'gluten?', N'taco_pastor.jpg', 1, 1, 1, '2023-05-02')
INSERT [dbo].[Product] VALUES (2, 1, N'Taco carnitas (3 st.)', N'Langzaam gegaard varkensvlees, salsa verde', 755, N'Gluten, selder', N'taco_carnitas.jpg', 1, 1, 2, '2019-03-01')
INSERT [dbo].[Product] VALUES (3, 1, N'Taco de pollo (3 st.)', N'Kip met chipotle', 708, N'gluten,lactose', N'taco_pollo.jpg', 2, 1, 3, '2019-03-01')
INSERT [dbo].[Product] VALUES (4, 1, N'Taco de birria (3 st.)', N'Rundvlees in consommé om in te dippen. Memo''s specialiteit!!', 849, N'GLUTEN, selderij, mosterd', N'taco_birria.jpg', 2, 1, 4, '2022-10-11')
INSERT [dbo].[Product] VALUES (5, 1, N'Taco vegetariano (3 st.)', N'Nopales, zwarte bonen, queso fresco', 660, N'melk', N'taco_veggie.jpg', 0, 1, 5, '2019-03-01')
INSERT [dbo].[Product] VALUES (6, 1, N'Taco de pescado (oud)', N'Gebakken kabeljauw, koolsla', 802, N'vis, gluten, ei', N'taco_vis.jpg', 1, 1, 6, '2017-08-20')
INSERT [dbo].[Product] VALUES (7, 1, N'Taco Kevin (oud)', N'Met frieten en mayonaise. Niet vragen.', 500, NULL, NULL, 0, 1, 99, '2012-02-14')
INSERT [dbo].[Product] VALUES (8, 1, N'Taco de lengua', N'Kalfstong', 802, N'gluten', N'taco_lengua.jpg', 1, 0, 7, '2021-01-15')
-- Nacho's (categorie 2 bestaat niet meer, maar de producten wel)
INSERT [dbo].[Product] VALUES (9, 2, N'Nacho''s Grande', N'Met kaas, jalapeños, guacamole en zure room', 943, N'melk', N'nachos.jpg', 2, 1, 1, '2013-06-01')
INSERT [dbo].[Product] VALUES (10, 2, N'Nacho''s Supreme', N'Zie Grande maar met gehakt', 1132, N'melk, selder', N'nachos2.jpg', 2, 1, 2, '2013-06-01')
-- Burrito's
INSERT [dbo].[Product] VALUES (11, 3, N'Burrito de pollo', N'Kip, rijst, bonen, kaas, pico de gallo', 1085, N'gluten, melk', N'burrito_pollo.jpg', 1, 1, 1, '2019-03-01')
INSERT [dbo].[Product] VALUES (12, 3, N'Burrito chili con carne', N'Rundergehakt, chili, rijst', 1085, N'gluten,melk,selder', N'burrito_chili.jpg', 3, 1, 2, '2019-03-01')
INSERT [dbo].[Product] VALUES (13, 3, N'Burrito vegetariano', N'Gegrilde groenten, zwarte bonen, rijst', 991, N'gluten', N'burrito_veggie.jpg', 0, 1, 3, '2019-03-01')
INSERT [dbo].[Product] VALUES (14, 3, N'Burrito XXL "El Rocky"', N'2 kg. Wie hem op krijgt in 15 min krijgt hem gratis + foto aan de muur', 1887, N'alles', N'elrocky.jpg', 3, 1, 4, '2016-04-01')
-- Desserts
INSERT [dbo].[Product] VALUES (15, 4, N'Churros con chocolate', N'5 churros met warme chocoladesaus', 566, N'gluten, ei, melk', NULL, 0, 1, 1, '2019-03-01')
INSERT [dbo].[Product] VALUES (16, 4, N'Flan de la abuela', N'Het recept van Memo''s grootmoeder', 472, N'ei, melk', N'flan.jpg', 0, 1, 2, '2019-03-01')
INSERT [dbo].[Product] VALUES (17, 4, N'Tres leches', N'Biscuit gedrenkt in drie soorten melk', 519, N'gluten,ei,melk,MELK', N'tresleches.jpg', 0, 1, 3, '2019-03-01')
-- Dranken
INSERT [dbo].[Product] VALUES (18, 5, N'Jarritos (diverse smaken)', NULL, 283, NULL, N'jarritos.jpg', 0, 1, 1, '2019-03-01')
INSERT [dbo].[Product] VALUES (19, 5, N'Horchata', N'Rijstdrank met kaneel, huisgemaakt', 330, N'noten? vraag aan Memo', N'horchata.jpg', 0, 1, 2, '2019-03-01')
INSERT [dbo].[Product] VALUES (20, 5, N'Corona', NULL, 330, N'gluten', N'corona.jpg', 0, 1, 3, '2019-03-01')
INSERT [dbo].[Product] VALUES (21, 5, N'Agua de jamaica', N'Hibiscus-ijsthee', 283, NULL, N'jamaica.jpg', 0, 0, 4, '2020-07-01')
INSERT [dbo].[Product] VALUES (22, 5, N'Margarita (alleen ter plaatse)', N'Er is geen ter plaatse', 708, NULL, NULL, 0, 1, 5, '2011-09-01')
-- Quesadilla's
INSERT [dbo].[Product] VALUES (23, 6, N'Quesadilla de queso', N'Oaxaca-kaas, epazote', 755, N'gluten, melk', N'quesadilla.jpg', 0, 1, 1, '2019-03-01')
INSERT [dbo].[Product] VALUES (24, 6, N'Quesadilla con piÃ±a', N'Met ananas! Nieuw!!', 802, N'gluten, melk', N'quesadilla_pina.jpg', 0, 1, 2, '2011-04-01')
INSERT [dbo].[Product] VALUES (25, 6, N'Quesadilla de champiÃ±ones', N'Champignons, kaas, chipotle', 802, N'gluten,melk', N'quesadilla_champ.jpg', 1, 1, 3, '2019-03-01')
INSERT [dbo].[Product] VALUES (26, 6, N'Quesadilla de flor de calabaza', N'Courgettebloem. Alleen in de zomer (zegt Memo)', 849, N'gluten, melk', N'quesadilla_flor.jpg', 0, 0, 4, '2021-06-10')
SET IDENTITY_INSERT [dbo].[Product] OFF
GO

-- -------------------------------------------------
-- Klanten
-- voor de nieuwsbrief (komt nog)
-- -------------------------------------------------
CREATE TABLE [dbo].[Klant](
    [Id] [int] IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [Naam] [nvarchar](100) NULL,
    [Email] [nvarchar](100) NULL,
    [Telefoon] [nvarchar](30) NULL,
    [Adres] [nvarchar](200) NULL,
    [Geboortedatum] [datetime] NULL,
    [FavorieteTaco] [nvarchar](100) NULL,
    [HoeGehoord] [nvarchar](200) NULL,
    [Nieuwsbrief] [bit] NULL DEFAULT 1,   -- standaard ingeschreven, anders schrijft niemand zich in
    [Opmerking] [nvarchar](500) NULL,
    [AangemaaktOp] [datetime] NULL
)
GO
INSERT [dbo].[Klant] VALUES (N'Jean-Pierre Vandenbroucke', N'jp.vdb@telenet-test.be', N'0477 12 34 56', N'Doorniksestraat 12, Kortrijk', '1968-02-11', N'Birria', N'Via Sammy', 1, N'schoonbroer van Sammy, WINDOWS VISTA', '2011-05-01')
INSERT [dbo].[Klant] VALUES (N'Marie Dewaele', N'marie.dewaele@voorbeeld.be', N'0486/22.33.44', N'Leiekaai 4, Kortrijk', '1990-07-23', N'Al pastor', N'Facebook', 1, NULL, '2014-03-12')
INSERT [dbo].[Klant] VALUES (N'Stijn Vercruysse', N'stijnv@voorbeeld.be', N'056 22 11 00', NULL, NULL, N'El Rocky', N'Foto aan de muur', 1, N'heeft El Rocky gehaald in 14 min 52', '2016-04-09')
INSERT [dbo].[Klant] VALUES (N'Lieselot Goethals', N'lieselot.g@voorbeeld.be', N'+32 470 99 88 77', N'Overleie 101, Kortrijk', '1985-12-01', N'Vegetariano', N'Google', 1, N'allergisch aan selder!!! (zegt ze)', '2018-09-30')
INSERT [dbo].[Klant] VALUES (N'Jacques Lefebvre', N'jacques.lefebvre@exemple.fr', N'+33 6 12 34 56 78', N'Rue de Lille 8, Halluin', NULL, N'Burrito', N'Bouche à oreille', 1, N'Frans, komt elke zaterdag', '2019-01-19')
INSERT [dbo].[Klant] VALUES (N'Kevin Destoovere', N'kevin.destoovere@hotmail-test.com', N'0499 00 00 01', N'Brussel', '1987-06-06', N'Taco Kevin', N'is de neef', 0, N'TEST ACCOUNT NIET WISSEN', '2011-03-01')
INSERT [dbo].[Klant] VALUES (N'Bart Vanhoutte', N'bartvh@voorbeeld.be', N'0475 55 66 77', N'Stationsplein 3, Kortrijk', '1979-04-30', N'Carnitas', N'Instagram', 1, N'feestje 80 pers. zie bestelling', '2025-05-02')
INSERT [dbo].[Klant] VALUES (N'Test Test', N'test@test.be', N'0000', N'test', '1900-01-01', N'test', N'test', 1, N'test van Kevin', '2011-03-01')
INSERT [dbo].[Klant] VALUES (N'Annelies Callens', N'a.callens@voorbeeld.be', N'0468 12 12 12', N'Groeningestraat 22, Kortrijk', '2001-10-10', N'Al pastor', N'Zora', 1, NULL, '2024-11-03')
GO

-- -------------------------------------------------
-- Bestellingen
-- telefonische bestellingen + aanvragen via contactformulier
-- Chantal tikt ze in via Admin_Oud.aspx (als ze tijd heeft)
-- Bedrag = wat de klant moet betalen, in euro, MET btw, MET korting
-- -------------------------------------------------
CREATE TABLE [dbo].[Bestelling](
    [Id] [int] IDENTITY(1000,1) NOT NULL PRIMARY KEY,
    [Naam] [nvarchar](100) NULL,
    [Telefoon] [nvarchar](30) NULL,
    [Email] [nvarchar](100) NULL,
    [Omschrijving] [nvarchar](max) NULL,
    [AfhaalMoment] [nvarchar](50) NULL,   -- vrij tekstveld want "vrijdag rond 7u" is ook een tijdstip
    [Bedrag] [decimal](10, 2) NULL,
    [Betaald] [bit] NULL,
    [Bron] [nvarchar](20) NULL,           -- 'telefoon', 'website', 'kassa'
    [AangemaaktOp] [datetime] NULL
)
GO
SET IDENTITY_INSERT [dbo].[Bestelling] ON
INSERT [dbo].[Bestelling] VALUES (1000, N'Test Test', N'0000', N'test@test.be', N'test', N'nu', 0.00, 1, N'website', '2011-03-02 23:41')
INSERT [dbo].[Bestelling] VALUES (1311, N'Marie Dewaele', N'0486/22.33.44', NULL, N'2x al pastor, 1x horchata', N'vrijdag 19u', 19.30, 1, N'telefoon', '2024-10-04 17:12')
INSERT [dbo].[Bestelling] VALUES (1312, N'Jean-Pierre', N'0477 12 34 56', NULL, N'4 burrito''s chili, extra pikant', N'dinsdag', 41.40, 0, N'telefoon', '2024-10-08 16:01')
INSERT [dbo].[Bestelling] VALUES (1313, N'Jacques', N'+33 6 12 34 56 78', N'jacques.lefebvre@exemple.fr', N'birria x2, churros', N'samedi 19h', 24.00, 1, N'website', '2024-10-12 11:30')
INSERT [dbo].[Bestelling] VALUES (1407, N'Bart Vanhoutte', N'0475 55 66 77', N'bartvh@voorbeeld.be', N'FEESTJE 80 PERS: 60x al pastor, 40x carnitas, 30x burrito pollo, 80x churros, 80x jarritos. Komen om 18u30 halen met bestelwagen. VASTE KLANT', N'zaterdag 17/05 18u30', 615.42, 0, N'telefoon', '2025-05-12 10:05')
INSERT [dbo].[Bestelling] VALUES (1408, N'Bart Vanhoutte', N'0475 55 66 77', N'bartvh@voorbeeld.be', N'FEESTJE 80 PERS (opnieuw ingegeven, eerste was fout?)', N'zaterdag 17/05 18u30', 615.42, 0, N'telefoon', '2025-05-12 10:09')
INSERT [dbo].[Bestelling] VALUES (1521, N'Annelies', N'0468 12 12 12', NULL, N'3x al pastor, ZONDER KORIANDER', N'zo 18u', 24.00, 1, N'website', '2026-09-27 15:44')
INSERT [dbo].[Bestelling] VALUES (1522, N'Lieselot Goethals', N'+32 470 99 88 77', N'lieselot.g@voorbeeld.be', N'2x vegetariano. GEEN SELDER!!!', N'woensdag 18u', 13.99, 1, N'telefoon', '2026-10-01 16:20')
INSERT [dbo].[Bestelling] VALUES (1523, N'<script>alert(1)</script>', N'1234', NULL, N'haha', N'nu', 0.00, 0, N'website', '2026-10-03 02:12')
SET IDENTITY_INSERT [dbo].[Bestelling] OFF
GO

-- -------------------------------------------------
-- Instellingen (key/value, handig!)
-- -------------------------------------------------
CREATE TABLE [dbo].[Instelling](
    [Sleutel] [nvarchar](50) NOT NULL PRIMARY KEY,
    [Waarde] [nvarchar](500) NULL
)
GO
INSERT [dbo].[Instelling] VALUES (N'Openingsuren', N'di-zo 11u30 - 22u')
INSERT [dbo].[Instelling] VALUES (N'Telefoon', N'056 00 00 00')
INSERT [dbo].[Instelling] VALUES (N'Nieuws', N'NIEUW: Quesadilla met ananas!! Kom proeven!')
INSERT [dbo].[Instelling] VALUES (N'AdminPaswoord', N'taco123')
INSERT [dbo].[Instelling] VALUES (N'BTW', N'21')
GO
