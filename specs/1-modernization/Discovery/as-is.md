# Nacho Average Taco: as-is of the legacy website

> **Copy** of [OLD/AS-IS.md](../../../OLD/AS-IS.md), made on 2026-12-10 for the `1-modernization` discovery; links rewritten to work from this folder. Change this copy, not the original.

> Describes the site as it exists on Kevin's USB stick (`OLD/src`), not the new system. Researched on 10 December 2026.
> Sprint 1 asks for an as-is of how the site shows the **menu, prices, allergens and opening hours**, with a source for every rule ([Sprint 1, p. 2](../../../01_Sprint1_Modernisering.pdf#page=2), [Sprint 1, p. 3](../../../01_Sprint1_Modernisering.pdf#page=3)). That is section 2. The rest is context.

**How to read this**

- Source links go to the file and line. Section 13 lists the full paths.
- **Tested** = I ran it (setup in section 12). **Inferred** = my conclusion. Anything else was read directly in the source. Reading code does not prove how the live server behaved.
- Passwords and customer data are left out on purpose. Only their location and type are given.

## 1. Summary

1. **The menu links are broken.** "Burrito's" opens the desserts, "Desserts" crashes, and no link leads to the burritos (2.1).
2. **"Actief" does nothing.** Three inactive dishes are still on the menu. Only dishes with `(oud)` in their name are hidden (2.2).
3. **Allergens are never shown**, although the database has them. The data is also too messy to publish as is (2.4).
4. **There are four versions of the opening hours**, and they disagree. The "NU OPEN!" label uses the hours of a Brazilian pizzeria tutorial: 18:00 to 23:00, every day (2.5).
5. **The admin saves prices 10 times too low.** Typing `8` for the taco al pastor shows € 0,80 on the menu, the price Sammy complained about (3.1).
6. **The manual for Chantal is wrong on most points**, including the discount (15% in the manual, 10% in the code) and how to enter prices (section 8).
7. **Every web order is saved twice, and phone-order discounts are applied twice** (3.2, 3.3).
8. **The Friday outages are probably a code fault, not server size.** All visitors share one database connection, which fails under parallel use (section 6).
9. **The database backup does not restore.** The products and orders fail to load; the rows can still be read from the script (section 5).
10. **In December, the snow effect wipes every public page.** This also affects the saved home and burrito pages in `wayback/` if you open them now (section 4).
11. **Passwords and customer data are in this repository** (section 7).

## 2. Menu, prices, allergens and opening hours

### 2.1 Categories and navigation

The same links are hard-coded on each public page ([Default.aspx:28-34](../../../OLD/src/wwwroot/Default.aspx#L28-L34), [Menu.aspx:27-33](../../../OLD/src/wwwroot/Menu.aspx#L27-L33), [Contact.aspx:26-32](../../../OLD/src/wwwroot/Contact.aspx#L26-L32)). Categories come from the database ([NachoDB_backup.sql:29-33](../../../OLD/src/db/NachoDB_backup.sql#L29-L33)).

| Link | Target | What the visitor gets | Status |
|---|---|---|---|
| MENU button | `Menu.aspx` | Taco's, because an empty `cat` becomes 1 ([Menu.aspx.vb:12-13](../../../OLD/src/wwwroot/Menu.aspx.vb#L12-L13)) | Works |
| Taco's | `?cat=1` | Taco's | Works |
| Quesadilla's | `?cat=6` | Quesadilla's | Works |
| Burrito's | `?cat=4` | **The desserts**, titled "Dessert's" ([NachoDB_backup.sql:31](../../../OLD/src/db/NachoDB_backup.sql#L31), [wayback/menu_burritos.html:29-43](../../../OLD/src/wayback/menu_burritos.html#L29-L43)) | **Known fault** |
| Desserts | `?cat=desserts` | **Error page**, "Object reference not set" ([wayback/menu_desserts.html:20-33](../../../OLD/src/wayback/menu_desserts.html#L20-L33)) | **Crash** |
| Dranken | `?cat=5` | Dranken | Works |
| *(no link)* | `?cat=3` | Burrito's ([NachoDB_backup.sql:30](../../../OLD/src/db/NachoDB_backup.sql#L30)) | Only by typing the URL |

- **Why Desserts crashes:** a text value is looked up by category name ([Menu.aspx.vb:25](../../../OLD/src/wwwroot/Menu.aspx.vb#L25)). The name in the database is `Dessert's`, not `desserts` ([NachoDB_backup.sql:31](../../../OLD/src/db/NachoDB_backup.sql#L31)). Nothing is found, and line 32 uses the result anyway ([Menu.aspx.vb:32](../../../OLD/src/wwwroot/Menu.aspx.vb#L32)). The saved live page shows the same line number ([wayback/menu_desserts.html:33](../../../OLD/src/wayback/menu_desserts.html#L33)).
- **What the code intended:** `cat=desserts` should show category 4 ([Menu.aspx.vb:22-24](../../../OLD/src/wwwroot/Menu.aspx.vb#L22-L24)). Sprint 1 says to show the desserts instead of rebuilding the crash ([Sprint 1, p. 2](../../../01_Sprint1_Modernisering.pdf#page=2)).
- Any unknown category crashes the same way, for example `?cat=2` (**tested**).
- The order of the links is fixed in the HTML. No code reads `Categorie.Volgorde`.

### 2.2 Which dishes are shown

| Rule | Source |
|---|---|
| Show all products of the category, sorted by `Volgorde` | [Menu.aspx.vb:34](../../../OLD/src/wwwroot/Menu.aspx.vb#L34) |
| Hide a product if its name contains `(oud)`, in lower case | [Menu.aspx.vb:38-41](../../../OLD/src/wwwroot/Menu.aspx.vb#L38-L41) |
| `Actief` is **not** checked, although it was meant for dishes taken off the menu | [Menu.aspx.vb:34](../../../OLD/src/wwwroot/Menu.aspx.vb#L34), [NachoDB_backup.sql:40](../../../OLD/src/db/NachoDB_backup.sql#L40) |
| Show photo, name, peppers, description and price | [Menu.aspx.vb:47-53](../../../OLD/src/wwwroot/Menu.aspx.vb#L47-L53) |
| One pepper icon per point of `Pikant` (0 to 3 according to the schema) | [Menu.aspx.vb:76-86](../../../OLD/src/wwwroot/Menu.aspx.vb#L76-L86), [NachoDB_backup.sql:51](../../../OLD/src/db/NachoDB_backup.sql#L51) |
| No photo name: use `geenfoto.jpg` | [Menu.aspx.vb:43-44](../../../OLD/src/wwwroot/Menu.aspx.vb#L43-L44) |
| No products: "Geen producten gevonden. Bel ons!" | [Menu.aspx.vb:57-59](../../../OLD/src/wwwroot/Menu.aspx.vb#L57-L59) |

The folder `images/producten/` is not on the stick. Kevin notes that the product photos have been gone since the 2019 move ([README_KEVIN.txt:33](../../../OLD/src/wwwroot/README_KEVIN.txt#L33)).

### 2.3 Prices on the menu

```
menu price = round(PrijsCentExcl / 100 × 1.06, 1 decimal), shown as "€ 8,00"
```

- The database holds cents **excluding** VAT ([NachoDB_backup.sql:39](../../../OLD/src/db/NachoDB_backup.sql#L39)). The calculation is in `NachoLogic.dll` ([Utils.vb:27-29](../../../OLD/src/wwwroot/App_Code/Utils.vb#L27-L29), [Menu.aspx.vb:45](../../../OLD/src/wwwroot/Menu.aspx.vb#L45)). See [NachoLogic.md](../../../OLD/NachoLogic.md), section 3.
- Exact halves round to the even digit. No current product hits that case.
- The price is formatted as Brazilian reais, then `R$` is replaced by `€` ([PizzaHelper.vb:11-14](../../../OLD/src/wwwroot/App_Code/PizzaHelper.vb#L11-L14), [Menu.aspx.vb:52](../../../OLD/src/wwwroot/Menu.aspx.vb#L52)).
- 6% is applied to everything, including beer and the margarita. No code reads the VAT settings in the config (0.06) ([web.config:17](../../../OLD/src/wwwroot/web.config#L17)) or the database (21) ([NachoDB_backup.sql:166](../../../OLD/src/db/NachoDB_backup.sql#L166)).

**What the old site shows** (**tested**: pages rendered with the original menu code, the original DLL and the data from the backup):

| Id | Dish | Cents excl. | Menu price | Peppers | `Actief` | Allergens in database (not shown) | Row |
|---|---|---|---|---|---|---|---|
| | **Taco's** (`cat=1`) | | | | | | |
| 1 | Taco al pastor (3 st.) | 755 | € 8,00 | 1 | 1 | `gluten?` | [NachoDB_backup.sql:59](../../../OLD/src/db/NachoDB_backup.sql#L59) |
| 2 | Taco carnitas (3 st.) | 755 | € 8,00 | 1 | 1 | `Gluten, selder` | [NachoDB_backup.sql:60](../../../OLD/src/db/NachoDB_backup.sql#L60) |
| 3 | Taco de pollo (3 st.) | 708 | € 7,50 | 2 | 1 | `gluten,lactose` | [NachoDB_backup.sql:61](../../../OLD/src/db/NachoDB_backup.sql#L61) |
| 4 | Taco de birria (3 st.) | 849 | € 9,00 | 2 | 1 | `GLUTEN, selderij, mosterd` | [NachoDB_backup.sql:62](../../../OLD/src/db/NachoDB_backup.sql#L62) |
| 5 | Taco vegetariano (3 st.) | 660 | € 7,00 | 0 | 1 | `melk` | [NachoDB_backup.sql:63](../../../OLD/src/db/NachoDB_backup.sql#L63) |
| 8 | Taco de lengua | 802 | € 8,50 | 1 | **0** | `gluten` | [NachoDB_backup.sql:66](../../../OLD/src/db/NachoDB_backup.sql#L66) |
| | **Quesadilla's** (`cat=6`) | | | | | | |
| 23 | Quesadilla de queso | 755 | € 8,00 | 0 | 1 | `gluten, melk` | [NachoDB_backup.sql:86](../../../OLD/src/db/NachoDB_backup.sql#L86) |
| 24 | Quesadilla con piÃ±a | 802 | € 8,50 | 0 | 1 | `gluten, melk` | [NachoDB_backup.sql:87](../../../OLD/src/db/NachoDB_backup.sql#L87) |
| 25 | Quesadilla de champiÃ±ones | 802 | € 8,50 | 1 | 1 | `gluten,melk` | [NachoDB_backup.sql:88](../../../OLD/src/db/NachoDB_backup.sql#L88) |
| 26 | Quesadilla de flor de calabaza | 849 | € 9,00 | 0 | **0** | `gluten, melk` | [NachoDB_backup.sql:89](../../../OLD/src/db/NachoDB_backup.sql#L89) |
| | **Burrito's** (`cat=3`, no link) | | | | | | |
| 11 | Burrito de pollo | 1085 | € 11,50 | 1 | 1 | `gluten, melk` | [NachoDB_backup.sql:71](../../../OLD/src/db/NachoDB_backup.sql#L71) |
| 12 | Burrito chili con carne | 1085 | € 11,50 | 3 | 1 | `gluten,melk,selder` | [NachoDB_backup.sql:72](../../../OLD/src/db/NachoDB_backup.sql#L72) |
| 13 | Burrito vegetariano | 991 | € 10,50 | 0 | 1 | `gluten` | [NachoDB_backup.sql:73](../../../OLD/src/db/NachoDB_backup.sql#L73) |
| 14 | Burrito XXL "El Rocky" | 1887 | € 20,00 | 3 | 1 | `alles` | [NachoDB_backup.sql:74](../../../OLD/src/db/NachoDB_backup.sql#L74) |
| | **Dessert's** (`cat=4`, behind the Burrito's link) | | | | | | |
| 15 | Churros con chocolate | 566 | € 6,00 | 0 | 1 | `gluten, ei, melk` | [NachoDB_backup.sql:76](../../../OLD/src/db/NachoDB_backup.sql#L76) |
| 16 | Flan de la abuela | 472 | € 5,00 | 0 | 1 | `ei, melk` | [NachoDB_backup.sql:77](../../../OLD/src/db/NachoDB_backup.sql#L77) |
| 17 | Tres leches | 519 | € 5,50 | 0 | 1 | `gluten,ei,melk,MELK` | [NachoDB_backup.sql:78](../../../OLD/src/db/NachoDB_backup.sql#L78) |
| | **Dranken** (`cat=5`) | | | | | | |
| 18 | Jarritos (diverse smaken) | 283 | € 3,00 | 0 | 1 | *(empty)* | [NachoDB_backup.sql:80](../../../OLD/src/db/NachoDB_backup.sql#L80) |
| 19 | Horchata | 330 | € 3,50 | 0 | 1 | `noten? vraag aan Memo` | [NachoDB_backup.sql:81](../../../OLD/src/db/NachoDB_backup.sql#L81) |
| 20 | Corona | 330 | € 3,50 | 0 | 1 | `gluten` | [NachoDB_backup.sql:82](../../../OLD/src/db/NachoDB_backup.sql#L82) |
| 21 | Agua de jamaica | 283 | € 3,00 | 0 | **0** | *(empty)* | [NachoDB_backup.sql:83](../../../OLD/src/db/NachoDB_backup.sql#L83) |
| 22 | Margarita (alleen ter plaatse) | 708 | € 7,50 | 0 | 1 | *(empty)* | [NachoDB_backup.sql:84](../../../OLD/src/db/NachoDB_backup.sql#L84) |
| | **Not on any menu page** | | | | | | |
| 6 | Taco de pescado (oud) | 802 | hidden by `(oud)` | 1 | 1 | `vis, gluten, ei` | [NachoDB_backup.sql:64](../../../OLD/src/db/NachoDB_backup.sql#L64) |
| 7 | Taco Kevin (oud) | 500 | hidden by `(oud)` | 0 | 1 | *(empty)* | [NachoDB_backup.sql:65](../../../OLD/src/db/NachoDB_backup.sql#L65) |
| 9 | Nacho's Grande | 943 | category 2 is gone | 2 | 1 | `melk` | [NachoDB_backup.sql:68](../../../OLD/src/db/NachoDB_backup.sql#L68) |
| 10 | Nacho's Supreme | 1132 | category 2 is gone | 2 | 1 | `melk, selder` | [NachoDB_backup.sql:69](../../../OLD/src/db/NachoDB_backup.sql#L69) |

`piÃ±a` and `champiÃ±ones` are stored with broken accents in the backup, and the old code shows them that way. The margarita's description says there is no "ter plaatse" ([NachoDB_backup.sql:84](../../../OLD/src/db/NachoDB_backup.sql#L84)).

**Search uses different rules** ([Menu.aspx.vb:64-74](../../../OLD/src/wwwroot/Menu.aspx.vb#L64-L74)):

- It searches name and description in all products, including `(oud)`, inactive and Nacho's.
- It shows the price **excluding** VAT, rounded to whole euros: `CInt(PrijsCentExcl / 100)`. The birria is € 8 in search and € 9,00 on the menu (**tested**).
- The page still says "Alle prijzen incl. BTW" ([Menu.aspx:47](../../../OLD/src/wwwroot/Menu.aspx#L47)).

### 2.4 Allergens

- No page reads `Product.Allergenen`. The menu only says "Allergieën? Vraag het aan onze medewerkers." ([Menu.aspx:48](../../../OLD/src/wwwroot/Menu.aspx#L48)). Kevin's to-do list still has "allergenen op het menu zetten?" ([README_KEVIN.txt:31](../../../OLD/src/wwwroot/README_KEVIN.txt#L31)).
- It is a free text field, filled in by Chantal ([NachoDB_backup.sql:41](../../../OLD/src/db/NachoDB_backup.sql#L41)). Problems in the data:

| Problem | Examples |
|---|---|
| Uncertain | `gluten?` ([NachoDB_backup.sql:59](../../../OLD/src/db/NachoDB_backup.sql#L59)), `noten? vraag aan Memo` ([NachoDB_backup.sql:81](../../../OLD/src/db/NachoDB_backup.sql#L81)) |
| Different words for what looks like one thing | `selder` ([NachoDB_backup.sql:60](../../../OLD/src/db/NachoDB_backup.sql#L60)) and `selderij` ([NachoDB_backup.sql:62](../../../OLD/src/db/NachoDB_backup.sql#L62)); `lactose` ([NachoDB_backup.sql:61](../../../OLD/src/db/NachoDB_backup.sql#L61)) and `melk` ([NachoDB_backup.sql:63](../../../OLD/src/db/NachoDB_backup.sql#L63)) |
| Not specific | `alles` ([NachoDB_backup.sql:74](../../../OLD/src/db/NachoDB_backup.sql#L74)) |
| Duplicates, mixed case and spacing | `gluten,ei,melk,MELK` ([NachoDB_backup.sql:78](../../../OLD/src/db/NachoDB_backup.sql#L78)) |
| Empty: none, or unknown? | Taco Kevin, jarritos, agua de jamaica, margarita ([NachoDB_backup.sql:65](../../../OLD/src/db/NachoDB_backup.sql#L65), [NachoDB_backup.sql:80](../../../OLD/src/db/NachoDB_backup.sql#L80), [NachoDB_backup.sql:83](../../../OLD/src/db/NachoDB_backup.sql#L83), [NachoDB_backup.sql:84](../../../OLD/src/db/NachoDB_backup.sql#L84)) |
| Possibly incomplete (**inferred**) | The taco vegetariano is the only taco with allergens filled in that does not list gluten ([NachoDB_backup.sql:63](../../../OLD/src/db/NachoDB_backup.sql#L63)) |

The food agency FAVV says allergen information for non-prepacked food must be clear and immediately accessible on site ([FAVV](https://favv-afsca.be/nl/themas/voeding/voeding-produceren-en-verkopen/allergenen)). I did not check whether the shop complies.

### 2.5 Opening hours

| Day | Home page | Menu page | Contact page | "NU OPEN!" label on home |
|---|---|---|---|---|
| Monday | closed (implied) | closed (implied) | gesloten | 18:00-23:00 |
| Tuesday to Thursday | 11:30-22:00 | 11:30-21:00 | 11:30-21:00 | 18:00-23:00 |
| Friday | 11:30-22:00 | 11:30-21:00 | 11:30-22:00 | 18:00-23:00 |
| Saturday, Sunday | 11:30-22:00 | 11:30-21:00 | 12:00-22:00 | 18:00-23:00 |
| **Source** | Database setting ([NachoDB_backup.sql:162](../../../OLD/src/db/NachoDB_backup.sql#L162), [Default.aspx.vb:15](../../../OLD/src/wwwroot/Default.aspx.vb#L15)) | Fixed text ([Menu.aspx:21-22](../../../OLD/src/wwwroot/Menu.aspx#L21-L22)) | Fixed text ([Contact.aspx:50-56](../../../OLD/src/wwwroot/Contact.aspx#L50-L56)) | Fixed in code ([PizzaHelper.vb:21-25](../../../OLD/src/wwwroot/App_Code/PizzaHelper.vb#L21-L25), [Default.aspx.vb:19-23](../../../OLD/src/wwwroot/Default.aspx.vb#L19-L23)) |

- The label ignores the day and uses the server clock. It says "Nu gesloten" at lunch and "NU OPEN!" on Monday evening.
- Holidays: "zie Facebook" ([Contact.aspx:58](../../../OLD/src/wwwroot/Contact.aspx#L58)), without a link.
- Sammy confirms the hours are wrong ([Sprint 1, p. 1](../../../01_Sprint1_Modernisering.pdf#page=1)), but nothing on the stick says which are right.

**Contact details:** Leieboord 7, 8500 Kortrijk ([Contact.aspx:41-44](../../../OLD/src/wwwroot/Contact.aspx#L41-L44)) and phone 056 00 00 00 ([Contact.aspx:22](../../../OLD/src/wwwroot/Contact.aspx#L22)). Both are fixed text. The `Telefoon` setting in the database ([NachoDB_backup.sql:163](../../../OLD/src/db/NachoDB_backup.sql#L163)) is not used.

## 3. Other business rules

### 3.1 Changing prices in the admin

| Step | What happens | Source |
|---|---|---|
| Show | `CInt(cents / 100)`: whole euros, excluding VAT. 755 is shown as 8 | [Admin_Oud.aspx.vb:108-111](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L108-L111) |
| Save | `CInt(typed price × 10)`, only for changed fields. Storing cents needs × 100 | [Admin_Oud.aspx.vb:124-127](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L124-L127) |
| Check | No minimum, maximum or confirmation | [Admin_Oud.aspx.vb:125-127](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L125-L127) |

**Tested** for the taco al pastor (current value: 755):

| Typed | Stored cents | Price on the menu |
|---|---|---|
| `8` | 80 | **€ 0,80** |
| `8,50` (the manual's example [Manual 2016:23-24](../../../OLD/src/Handleiding%20website%20voor%20Chantal%20%282016%29.txt#L23-L24)) | 85 | € 0,90 |
| `8.50` (with a point) | 8500 | € 90,10 |
| `75,5` | 755 | € 8,00 |

Sammy says this taco stood at € 0,80 for two weeks ([Sprint 1, p. 1](../../../01_Sprint1_Modernisering.pdf#page=1)). That matches typing `8`. That this is how it happened is **inferred**.

### 3.2 Discounts

```
regular customer (phone number in the DLL):  amount × 0.90
then, if the amount is above € 250:          amount × 0.95
then round to 2 decimals
```

- The rules are in the DLL; see [NachoLogic.md](../../../OLD/NachoLogic.md), section 4. They only apply to the order list and phone orders in the admin ([Admin_Oud.aspx.vb:77](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L77), [Admin_Oud.aspx.vb:92](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L92)). Visitors never see them.
- The phone number must match exactly. The same number without spaces is not recognised (**tested**).
- **Double discount:** the discounted amount is saved ([Admin_Oud.aspx.vb:92-99](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L92-L99)), and the order list then applies the discount again as "Te betalen" ([Admin_Oud.aspx.vb:77](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L77)). The schema says `Bedrag` already includes the discount ([NachoDB_backup.sql:126](../../../OLD/src/db/NachoDB_backup.sql#L126)). With the stored data (**tested** with the DLL):

| Order | Stored amount | Shown as "Te betalen" |
|---|---|---|
| 1311 | € 19,30 | € 17,37 |
| 1312 | € 41,40 | € 37,26 |
| 1407 and 1408 | € 615,42 | € 526,18 |

- **Ordering more can cost less:** € 250 stays € 250, but € 250,01 becomes € 237,51. For regular customers the jump is at € 277,78 before discount (**tested**).

### 3.3 Web orders (contact page)

1. Only name and phone are checked ([Contact.aspx.vb:12](../../../OLD/src/wwwroot/Contact.aspx.vb#L12)). The order text is marked as required ([Contact.aspx:71](../../../OLD/src/wwwroot/Contact.aspx#L71)), but an empty order is accepted (**tested**).
2. The site saves a customer ([Contact.aspx.vb:24-31](../../../OLD/src/wwwroot/Contact.aspx.vb#L24-L31)) and an order with amount 0 ([Contact.aspx.vb:34-39](../../../OLD/src/wwwroot/Contact.aspx.vb#L34-L39)).
3. It mails the shop, and the customer if an address was given ([Contact.aspx.vb:47-53](../../../OLD/src/wwwroot/Contact.aspx.vb#L47-L53)). Chantal calls back ([Contact.aspx:62](../../../OLD/src/wwwroot/Contact.aspx#L62)).

Faults:

- **Every order is saved twice**, and so is the customer. The button is linked to its code in two places ([Contact.aspx:82](../../../OLD/src/wwwroot/Contact.aspx#L82), [Contact.aspx.vb:11](../../../OLD/src/wwwroot/Contact.aspx.vb#L11)). **Tested:** one click gave two orders and two customers. The mail code is in the same routine, so it also runs twice. The manual blames the customer for clicking twice ([Manual 2016:49-50](../../../OLD/src/Handleiding%20website%20voor%20Chantal%20%282016%29.txt#L49-L50)).
- **The newsletter checkbox is ignored.** Both outcomes save "1" ([Contact.aspx.vb:31](../../../OLD/src/wwwroot/Contact.aspx.vb#L31)) (**tested**).
- **An invalid birth date crashes the page** before anything is saved ([Contact.aspx.vb:20](../../../OLD/src/wwwroot/Contact.aspx.vb#L20)) (**tested**).
- Every order creates a new customer record; existing customers are not looked up ([Contact.aspx.vb:23-24](../../../OLD/src/wwwroot/Contact.aspx.vb#L23-L24)).

### 3.4 Phone orders

- Chantal types the total herself; nothing is calculated from the menu ([Admin_Oud.aspx:43](../../../OLD/src/wwwroot/Admin_Oud.aspx#L43), [Admin_Oud.aspx.vb:89](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L89)). Text that is not a number is silently saved as € 0 ([Admin_Oud.aspx.vb:87-91](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L87-L91)) (**tested**).
- Orders have no product lines, only free text ([NachoDB_backup.sql:133](../../../OLD/src/db/NachoDB_backup.sql#L133)). The pickup time is free text too ([NachoDB_backup.sql:134](../../../OLD/src/db/NachoDB_backup.sql#L134)).
- No code marks an order as paid, changes it or deletes it.

### 3.5 Rules that are not in code

- El Rocky is free if you finish it within 15 minutes ([NachoDB_backup.sql:74](../../../OLD/src/db/NachoDB_backup.sql#L74)).
- Flor de calabaza is only for the summer ([NachoDB_backup.sql:89](../../../OLD/src/db/NachoDB_backup.sql#L89)).

## 4. Pages and features

"Works" below means it ran in my test setup or on the saved pages.

| Page or feature | Status | Notes |
|---|---|---|
| Home | Works, slow | See section 6 ([Default.aspx:38-63](../../../OLD/src/wwwroot/Default.aspx#L38-L63)) |
| Menu and search | Partly broken | See 2.1 to 2.3 |
| Contact and order form | Works, with faults | See 3.3 |
| Admin: orders, prices, news, customers | Works, with faults | There is no screen for products, `Actief`, allergens or opening hours ([Admin_Oud.aspx:33-61](../../../OLD/src/wwwroot/Admin_Oud.aspx#L33-L61)) |
| "Taco van de week" | Faulty | A new random taco on every page load, not weekly. It can pick inactive and `(oud)` tacos ([Default.aspx.vb:25-40](../../../OLD/src/wwwroot/Default.aspx.vb#L25-L40)). The saved page shows "Taco Kevin (oud)" ([wayback/index.html:38](../../../OLD/src/wayback/index.html#L38)) |
| Visitor counter | Works | Counts sessions in a text file ([Global.asax:16-20](../../../OLD/src/wwwroot/Global.asax#L16-L20)) |
| News ticker | Works | Text from the database ([Default.aspx:38](../../../OLD/src/wwwroot/Default.aspx#L38), [NachoDB_backup.sql:164](../../../OLD/src/db/NachoDB_backup.sql#L164)) |
| Snow in December | **Breaks the site** | `document.write` runs after the page has loaded and replaces it ([kevin.js:14-20](../../../OLD/src/wwwroot/js/kevin.js#L14-L20)). **Tested** in Edge with a saved page: only 40 asterisks were left |
| Music player | Dead | Uses Flash ([Default.aspx:46-50](../../../OLD/src/wwwroot/Default.aspx#L46-L50)). Its files are not on the stick. Adobe has blocked Flash content since January 2021 ([Adobe](https://www.adobe.com/products/flashplayer/end-of-life.html)) |
| Google map | Probably dead | The config says the key stopped working around 2018 ([web.config:18](../../../OLD/src/wwwroot/web.config#L18)). There is a fallback text ([kevin.js:39-41](../../../OLD/src/wwwroot/js/kevin.js#L39-L41)) |
| Newsletter | Never built | "komt nog" ([NachoDB_backup.sql:95](../../../OLD/src/db/NachoDB_backup.sql#L95)) |
| Right-click block | Works as written | Shows a copyright message ([kevin.js:31-35](../../../OLD/src/wwwroot/js/kevin.js#L31-L35)) |
| jQuery | Unused | Loaded on each public page ([Default.aspx:10](../../../OLD/src/wwwroot/Default.aspx#L10)), but no script uses it |
| Other dead code | Unused | `PrecoGrande` and `Tamanhos` ([PizzaHelper.vb:16-19](../../../OLD/src/wwwroot/App_Code/PizzaHelper.vb#L16-L19), [PizzaHelper.vb:28](../../../OLD/src/wwwroot/App_Code/PizzaHelper.vb#L28)); `toonActie` ([kevin.js:51-53](../../../OLD/src/wwwroot/js/kevin.js#L51-L53)); `NaarCentExcl` in the DLL |

**Images:** `memo_grill_HQ.jpg` is a placeholder with the text "[ foto: Memo aan de grill ]", not a real photo. `logo.gif` reads "La taqueria de Kortrijk! - sinds 2011", with a broken character at the start. The other three are decoration.

## 5. Database

SQL Server 2008 Express, according to the script ([NachoDB_backup.sql:6](../../../OLD/src/db/NachoDB_backup.sql#L6)). The script dates from 2019; the data was exported again in October 2026 ([NachoDB_backup.sql:3-5](../../../OLD/src/db/NachoDB_backup.sql#L3-L5)).

| Table | Rows | Contents | Source |
|---|---|---|---|
| `Categorie` | 5 | Menu categories; number 2 (Nacho's) was removed in 2014 | [NachoDB_backup.sql:19-33](../../../OLD/src/db/NachoDB_backup.sql#L19-L33) |
| `Product` | 26 | Dishes, see 2.3 | [NachoDB_backup.sql:43-89](../../../OLD/src/db/NachoDB_backup.sql#L43-L89) |
| `Klant` | 9 | Personal data, including 2 test records | [NachoDB_backup.sql:97-119](../../../OLD/src/db/NachoDB_backup.sql#L97-L119) |
| `Bestelling` | 9 | Orders; order numbers have large gaps | [NachoDB_backup.sql:128-150](../../../OLD/src/db/NachoDB_backup.sql#L128-L150) |
| `Instelling` | 5 | Settings. The code only uses `Openingsuren` and `Nieuws` | [NachoDB_backup.sql:157-166](../../../OLD/src/db/NachoDB_backup.sql#L157-L166) |

There are no links (foreign keys) between the tables, and apart from the keys every column may be empty.

**The backup script fails.** `Product` and `Bestelling` are filled without column names, which SQL Server refuses here (error 8101) ([NachoDB_backup.sql:57-59](../../../OLD/src/db/NachoDB_backup.sql#L57-L59), [NachoDB_backup.sql:141-142](../../../OLD/src/db/NachoDB_backup.sql#L141-L142)). **Tested** on SQL Server 2022: 0 products and 0 orders were loaded; the other three tables were fine.

**Order data that the code cannot explain:**

| Observation | Why it is odd |
|---|---|
| Web orders 1313 and 1521 have an amount of € 24,00 ([NachoDB_backup.sql:145](../../../OLD/src/db/NachoDB_backup.sql#L145), [NachoDB_backup.sql:148](../../../OLD/src/db/NachoDB_backup.sql#L148)) | The form always saves 0 ([Contact.aspx.vb:39](../../../OLD/src/wwwroot/Contact.aspx.vb#L39)) |
| Some orders are marked as paid ([NachoDB_backup.sql:143](../../../OLD/src/db/NachoDB_backup.sql#L143), [NachoDB_backup.sql:145](../../../OLD/src/db/NachoDB_backup.sql#L145), [NachoDB_backup.sql:148-149](../../../OLD/src/db/NachoDB_backup.sql#L148-L149)) | No code can do that |
| Web orders appear once ([NachoDB_backup.sql:145](../../../OLD/src/db/NachoDB_backup.sql#L145), [NachoDB_backup.sql:148](../../../OLD/src/db/NachoDB_backup.sql#L148), [NachoDB_backup.sql:150](../../../OLD/src/db/NachoDB_backup.sql#L150)) | The form saves them twice |
| Party order 1407 is € 615,42 ([NachoDB_backup.sql:146](../../../OLD/src/db/NachoDB_backup.sql#L146)) | At today's menu prices its contents come to € 1.865, or € 1.594,58 after discounts |
| Party order 1408 repeats 1407, "eerste was fout?" ([NachoDB_backup.sql:147](../../../OLD/src/db/NachoDB_backup.sql#L147)) | Unclear which one counts |
| Order 1311 is € 19,30 ([NachoDB_backup.sql:143](../../../OLD/src/db/NachoDB_backup.sql#L143)) | Today's menu prices give € 19,50, or € 17,55 after discount |

**Inferred:** someone edits the database directly, or the export was cleaned up. Kevin does call direct price changes in the database "veiliger" ([README_KEVIN.txt:28](../../../OLD/src/wwwroot/README_KEVIN.txt#L28)).

## 6. Technology, hosting and performance

```
Browser ── IIS, ASP.NET WebForms (VB.NET) ──┬── DB.vb ── SQL Server Express (same machine)
                                            ├── Utils.vb ── NachoLogic.dll (prices, discounts)
                                            ├── Utils.vb ── Hotmail SMTP
                                            └── App_Data/teller.txt (visitor counter)
```

| Part | Details | Source |
|---|---|---|
| Framework | The live server ran .NET Framework 4 with ASP.NET 4.8 | [wayback/menu_desserts.html:46](../../../OLD/src/wayback/menu_desserts.html#L46) |
| Hosting | One server in the cellar, deployed by copying files. It is now broken, and the site is offline | [README_KEVIN.txt:8-12](../../../OLD/src/wwwroot/README_KEVIN.txt#L8-L12), [Opdracht, p. 3](../../../00_Opdracht.pdf#page=3) |
| Page header and navigation | Copied into each public page | [Default.aspx:17-36](../../../OLD/src/wwwroot/Default.aspx#L17-L36), [Menu.aspx:16-35](../../../OLD/src/wwwroot/Menu.aspx#L16-L35), [Contact.aspx:17-34](../../../OLD/src/wwwroot/Contact.aspx#L17-L34) |
| Layout | Fixed width of 960 pixels, so not made for phones | [style.css:14-15](../../../OLD/src/wwwroot/css/style.css#L14-L15) |
| External services | Google-hosted jQuery, Google Maps, Hotmail | [Contact.aspx:9-11](../../../OLD/src/wwwroot/Contact.aspx#L9-L11), [web.config:12-15](../../../OLD/src/wwwroot/web.config#L12-L15) |

**Support status:** SQL Server 2008 support ended in July 2019 ([Microsoft](https://learn.microsoft.com/en-us/lifecycle/products/microsoft-sql-server-2008)). .NET Framework 4.8 has no end date listed ([Microsoft](https://learn.microsoft.com/en-us/lifecycle/products/microsoft-net-framework)).

**Mail has probably failed since September 2024 (inferred).** The site logs in to Hotmail with a name and password ([Utils.vb:45-53](../../../OLD/src/wwwroot/App_Code/Utils.vb#L45-L53)). Microsoft stopped allowing that for Outlook accounts on 16 September 2024 ([Microsoft](https://support.microsoft.com/en-us/office/modern-authentication-methods-now-needed-to-continue-syncing-outlook-email-in-non-microsoft-email-apps-c5d65390-9676-4763-b41f-d7986499a90d)). The code ignores mail errors ([Utils.vb:54-56](../../../OLD/src/wwwroot/App_Code/Utils.vb#L54-L56)), so the site would not show it.

**Why the home page is slow:**

- A deliberate wait of 1.5 seconds on every load ([Default.aspx.vb:11-13](../../../OLD/src/wwwroot/Default.aspx.vb#L11-L13)).
- A 10.4 MB image (3600 × 2700), shown at 300 × 220 ([Default.aspx:44](../../../OLD/src/wwwroot/Default.aspx#L44)).
- 30 database queries per load, because the category is fetched again for every product ([Default.aspx.vb:26-34](../../../OLD/src/wwwroot/Default.aspx.vb#L26-L34)) (**tested**).

**Why the site goes down on Fridays:** all visitors share one database connection ([DB.vb:12-14](../../../OLD/src/wwwroot/App_Code/DB.vb#L12-L14)). **Tested** with the original `DB.vb`: one user had no errors, but with 8 at once 342 of 400 queries failed. Some gave the same "ExecuteReader requires an open and available Connection" error that Kevin reports ([README_KEVIN.txt:40-41](../../../OLD/src/wwwroot/README_KEVIN.txt#L40-L41)). That this caused the real outages is **inferred**. The automatic reconnect only reacts to `SqlException` ([Global.asax:32-34](../../../OLD/src/wwwroot/Global.asax#L32-L34)); the errors in the test were all a different type.

## 7. Security and privacy

Admin and security are out of scope for sprint 1, but the new code and repo may not contain secrets ([Sprint 1, p. 3](../../../01_Sprint1_Modernisering.pdf#page=3)). This repository already does, through `OLD/src`.

| Finding | Location |
|---|---|
| Mail password and database password (the `sa` administrator account) in plain text | [web.config:15](../../../OLD/src/wwwroot/web.config#L15), [web.config:22](../../../OLD/src/wwwroot/web.config#L22) |
| Admin password in plain text, in four files | [web.config:10](../../../OLD/src/wwwroot/web.config#L10), [README_KEVIN.txt:23-24](../../../OLD/src/wwwroot/README_KEVIN.txt#L23-L24), [Manual 2016:15-16](../../../OLD/src/Handleiding%20website%20voor%20Chantal%20%282016%29.txt#L15-L16), [NachoDB_backup.sql:165](../../../OLD/src/db/NachoDB_backup.sql#L165) |
| Admin login can be bypassed with a cookie; its value is not checked (**tested**) | [Admin_Oud.aspx.vb:28-31](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L28-L31) |
| Admin password accepted in the URL, and a wrong guess reveals its first two characters | [Admin_Oud.aspx.vb:24-27](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L24-L27), [Admin_Oud.aspx.vb:48](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L48) |
| A debug URL shows the database and mail passwords without login (**tested** with dummy values) | [Admin_Oud.aspx.vb:14-22](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L14-L22) |
| Search engines are invited to index the admin page | [Admin_Oud.aspx:8](../../../OLD/src/wwwroot/Admin_Oud.aspx#L8) |
| Visitor input goes straight into SQL (SQL injection) | [Menu.aspx.vb:25](../../../OLD/src/wwwroot/Menu.aspx.vb#L25), [Menu.aspx.vb:66](../../../OLD/src/wwwroot/Menu.aspx.vb#L66), [Contact.aspx.vb:26-27](../../../OLD/src/wwwroot/Contact.aspx.vb#L26-L27) |
| Order text is shown in the admin without escaping. Order 1523 contains a script as its customer name | [Admin_Oud.aspx.vb:72-75](../../../OLD/src/wwwroot/Admin_Oud.aspx.vb#L72-L75), [NachoDB_backup.sql:150](../../../OLD/src/db/NachoDB_backup.sql#L150) |
| Full error pages and request traces are open to everyone | [web.config:29](../../../OLD/src/wwwroot/web.config#L29), [web.config:35](../../../OLD/src/wwwroot/web.config#L35) |

**Personal data**

- `Klant` holds names, e-mail addresses, phone numbers, home addresses and birth dates ([NachoDB_backup.sql:111-119](../../../OLD/src/db/NachoDB_backup.sql#L111-L119)). `Bestelling` holds names, phone numbers and e-mail addresses ([NachoDB_backup.sql:142-150](../../../OLD/src/db/NachoDB_backup.sql#L142-L150)).
- One customer note mentions an allergy, which is health information ([NachoDB_backup.sql:114](../../../OLD/src/db/NachoDB_backup.sql#L114)). A matching request is in an order ([NachoDB_backup.sql:149](../../../OLD/src/db/NachoDB_backup.sql#L149)).
- Customers are signed up for the newsletter whatever they choose ([Contact.aspx.vb:31](../../../OLD/src/wwwroot/Contact.aspx.vb#L31), [NachoDB_backup.sql:106](../../../OLD/src/db/NachoDB_backup.sql#L106)).
- The four regular customers' phone numbers are in the DLL, and [NachoLogic.md](../../../OLD/NachoLogic.md) repeats them in plain text. All four match customers in the database (**tested**).
- The public pages have no privacy notice, and no code deletes old data.

## 8. Where the sources disagree

| Topic | One source says | The code or another source says |
|---|---|---|
| Entering prices | Manual: including VAT, like `8,50` ([Manual 2016:23-26](../../../OLD/src/Handleiding%20website%20voor%20Chantal%20%282016%29.txt#L23-L26)) | Admin page: "prijs zonder btw!" ([Admin_Oud.aspx:49](../../../OLD/src/wwwroot/Admin_Oud.aspx#L49)). Either way the result is wrong (3.1) |
| Regular customer discount | Manual: 15% ([Manual 2016:55](../../../OLD/src/Handleiding%20website%20voor%20Chantal%20%282016%29.txt#L55)) | DLL: 10% (3.2) |
| Removing a dish | Manual: untick "Actief" under "Producten" ([Manual 2016:31-33](../../../OLD/src/Handleiding%20website%20voor%20Chantal%20%282016%29.txt#L31-L33)) | That screen does not exist ([Admin_Oud.aspx:33-61](../../../OLD/src/wwwroot/Admin_Oud.aspx#L33-L61)), and `Actief` is ignored |
| Changing opening hours | Manual: under "Instellingen", updates all pages ([Manual 2016:39-42](../../../OLD/src/Handleiding%20website%20voor%20Chantal%20%282016%29.txt#L39-L42)) | That screen does not exist, and only the home page reads the setting (2.5) |
| Double web orders | Manual: the customer clicked twice ([Manual 2016:49-50](../../../OLD/src/Handleiding%20website%20voor%20Chantal%20%282016%29.txt#L49-L50)) | The code saves each order twice (3.3) |
| VAT rate | Config ([web.config:17](../../../OLD/src/wwwroot/web.config#L17)) and DLL: 6% | Database: 21% ([NachoDB_backup.sql:166](../../../OLD/src/db/NachoDB_backup.sql#L166)), not used |
| Friday outages | Kevin: too many visitors, bigger server? ([README_KEVIN.txt:37](../../../OLD/src/wwwroot/README_KEVIN.txt#L37)) | Shared database connection (section 6) |
| Desserts error | Kevin: "soms" ([README_KEVIN.txt:42](../../../OLD/src/wwwroot/README_KEVIN.txt#L42)) | Always, with the current data (2.1) |
| Typing `<` in a form | Config: allowed, to avoid a crash ([web.config:31-32](../../../OLD/src/wwwroot/web.config#L31-L32)) | **Tested** on ASP.NET 4.8: still refused with an error. Yet web order 1523 contains `<script>` ([NachoDB_backup.sql:150](../../../OLD/src/db/NachoDB_backup.sql#L150)), so the live server may have been set up differently |
| Saved pages | Presented as copies of the live site ([wayback/menu_burritos.html:11](../../../OLD/src/wayback/menu_burritos.html#L11)) | Links and photo names were changed ([wayback/menu_burritos.html:20-32](../../../OLD/src/wayback/menu_burritos.html#L20-L32)), so they are not exact copies |

## 9. Dependence on people

- **Kevin** built everything and no longer replies ([Opdracht, p. 1](../../../00_Opdracht.pdf#page=1)). The DLL's source code is on his laptop ([README_KEVIN.txt:17](../../../OLD/src/wwwroot/README_KEVIN.txt#L17)), and the manual sends new regular customers to him ([Manual 2016:56-57](../../../OLD/src/Handleiding%20website%20voor%20Chantal%20%282016%29.txt#L56-L57)).
- **The DLL's logic is not lost.** It is small and fully described in [NachoLogic.md](../../../OLD/NachoLogic.md).
- **Memo** is "de enige die weet hoe het werkt" ([Opdracht, p. 1](../../../00_Opdracht.pdf#page=1)). The database refers to him for allergens and seasonal dishes ([NachoDB_backup.sql:81](../../../OLD/src/db/NachoDB_backup.sql#L81), [NachoDB_backup.sql:89](../../../OLD/src/db/NachoDB_backup.sql#L89)).
- **Chantal** enters phone orders "als ze tijd heeft" ([NachoDB_backup.sql:125](../../../OLD/src/db/NachoDB_backup.sql#L125)), so the order list is probably incomplete (**inferred**).
- **The stick is not complete** ([Opdracht, p. 3](../../../00_Opdracht.pdf#page=3)). Missing at least: product photos, the music player files and the DLL source.

## 10. Check of NachoLogic.md

I decompiled the DLL again and called its methods. The formulas, the example results I re-ran, the phone matching, the metadata and the list of callers are **correct**. These points need a correction or addition:

| Claim | Finding |
|---|---|
| Moving to the DLL "changed customer-facing prices" ([NachoLogic.md:59](../../../OLD/NachoLogic.md#L59), [NachoLogic.md:138](../../../OLD/NachoLogic.md#L138)) | **Not supported.** The old and new formulas give the same price for all 26 current products (**tested**). Prices from 2016 are unknown |
| "Every edited price is stored 10× too low" ([NachoLogic.md:148](../../../OLD/NachoLogic.md#L148)) | **Not always.** `8.50` with a point is stored 10 times too high (3.1) |
| 6% is "the Belgian rate for food" ([NachoLogic.md:43](../../../OLD/NachoLogic.md#L43)) | **Too simple.** The site also applies it to alcohol; see question 5 |
| SQL injection through the phone number ([NachoLogic.md:149](../../../OLD/NachoLogic.md#L149)) | **Correct but incomplete.** Search, category and e-mail have it too (section 7) |
| Price jump at € 250 ([NachoLogic.md:135](../../../OLD/NachoLogic.md#L135)) | **Correct**, but for regular customers it is at € 277,78 before discount |
| Copyright 2016 ([NachoLogic.md:13](../../../OLD/NachoLogic.md#L13)) | **Correct**, but the file header gives 20 November 2026 as the build date. Such a date can be unreliable |

## 11. Questions for the customer

**Needed for the menu, prices, allergens and hours**

1. What are the correct opening hours per day, and on holidays?
2. Which dishes are really on the menu today? Sammy says half of it is gone ([Sprint 1, p. 1](../../../01_Sprint1_Modernisering.pdf#page=1)). In particular: lengua, agua de jamaica, flor de calabaza and the margarita.
3. Which allergens does each dish contain? Memo should confirm every dish, starting with `gluten?`, `noten?`, `alles` and the empty ones.
4. Are the menu prices in 2.3 the same as on the chalkboard? What are the lowest and highest prices that make sense?
5. Which VAT rates does the accountant use? The site uses 6% for everything, but a 2020 government text says alcoholic drinks sold without extra service are taxed at 21% ([Justel](https://www.ejustice.just.fgov.be/cgi_loi/change_lg.pl?language=nl&la=N&cn=2020060804&table_name=wet)). An increase for takeaway meals was also planned for 2026 ([federal government](https://news.belgium.be/nl/hervorming-van-bepaalde-btw-tarieven), seen only as a search summary). I could not confirm the current rate.

**Needed later, for ordering**

6. Is the regular customer discount 10% or 15%? Who are the regular customers, and who may add one?
7. Is the extra 5% above € 250 intended, and does it combine with the regular customer discount?
8. Which amount did customers actually pay: "Bedrag" or "Te betalen"?
9. Did order mails still arrive before the server broke? If not, how did Chantal see web orders?
10. May the old customer data be kept, and for how long? Did anyone agree to the newsletter?
11. Are the passwords on the stick still used anywhere? If so, they need to be changed.

## 12. What was tested, and what was not

All tests ran on copies in a temporary folder, with dummy passwords. No host, account or address from the files was contacted.

| Test | Setup | Limits |
|---|---|---|
| Pages, forms, admin | Original pages and DLL on ASP.NET 4.8 | `DB.vb` was replaced by a stand-in that reads the backup file and logs changes. Passwords and mail settings were replaced. No IIS |
| Prices and discounts | Original DLL, called directly | None known |
| Backup | Original script on SQL Server 2022 | Not the 2008 version |
| Shared connection | Original `DB.vb` with 1 and 8 parallel users on SQL Server 2022 | Artificial load, not real Friday traffic |
| December snow | Saved burrito page in Edge | Not the live page, but the same script |

**Not verified:** the live server's IIS settings, whether mail works, whether the passwords still work, the map, SQL injection (read in the code, not tried), the real cause of the outages and of the € 0,80 price, and the current VAT rate for takeaway.

## 13. Source files

| Name in links | Path in the repository |
|---|---|
| `.aspx`, `.aspx.vb`, `Global.asax`, `web.config`, `README_KEVIN.txt` | `OLD/src/wwwroot/` |
| `DB.vb`, `Utils.vb`, `PizzaHelper.vb` | `OLD/src/wwwroot/App_Code/` |
| `NachoLogic.dll` | `OLD/src/wwwroot/Bin/` |
| `kevin.js`, `style.css` | `OLD/src/wwwroot/js/`, `OLD/src/wwwroot/css/` |
| Images | `OLD/src/wwwroot/images/` |
| `NachoDB_backup.sql` | `OLD/src/db/` |
| `wayback/…` | `OLD/src/wayback/` (saved by Zora on 14 October 2026) |
| `Manual 2016` | `OLD/src/Handleiding website voor Chantal (2016).txt` |
| `NachoLogic.md` | `OLD/` |
| `Opdracht`, `Sprint 1` | `00_Opdracht.pdf`, `01_Sprint1_Modernisering.pdf` |

`00_Retro_en_ronde_tafel.pdf` was also read. It only covers the team's retros and says nothing about the old site.
