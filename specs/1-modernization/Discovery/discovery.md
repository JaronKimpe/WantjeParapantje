---
feature: 1-modernization
phase: discovery
status: in-progress
updated: 2026-12-10
---

# Modernization (spec 1): Discovery

> Covers **spec 1 only**: the old site's behaviour, unchanged, on new technology. Fixing the faults and everything the customer wants to be different is spec 2, a separate feature.
>
> **Guiding rule (user, 2026-12-10): the new site works exactly as the old one.** Only the brief makes exceptions: crashes show what the code intended, and the items the brief removes or renews. When in doubt, the old behaviour wins.
>
> Source names: **O** = [00_Opdracht.pdf](../../../00_Opdracht.pdf), **S1** = [01_Sprint1_Modernisering.pdf](../../../01_Sprint1_Modernisering.pdf), **AS-IS** = [as-is.md](as-is.md), this feature's copy of `OLD/AS-IS.md` and the as-is spec this document refers to.

## Summary

Nacho Average Taco has no working website: the server is broken, and the menu page had been failing for years. Spec 1 rebuilds the site **as it is now** on new technology, for visitors who mostly come by phone: the same pages, addresses, texts, 22 visible dishes, prices, opening hours and known faults, with the menu data in a file. Only the brief makes exceptions: crashes show what the code intended, the look is new and works on a phone, photos are placeholders, and the order form, admin, music, sombrero and Comic Sans are left out. We know it worked when automated tests show the same menu, prices and faults as the old site, and no crash is left. Spec 2 then changes behaviour on purpose.

## Business problem

Nacho Average Taco has no working website. The server in the cellar is broken (S1 p. 2) and the old site runs nowhere (O p. 3). Before that, the menu page, "de belangrijkste pagina, want daar zien ze wat we verkopen", had been broken for about three years (S1 p. 1). Visitors, most of whom arrive on a phone through Instagram (S1 p. 2), cannot see what the shop sells or when it is open.

The site also cannot be maintained: its builder no longer replies (O p. 1), the price rules sit in a DLL whose source is lost (AS-IS section 9), and nobody knows exactly what it does (S1 p. 1). Sammy wants it modern, but "er mag niks veranderen", because his regular customers know the site (S1 p. 1).

That is why the work is split in two. Spec 1 moves the known behaviour over, faults included, so there is a working, tested and documented baseline. Spec 2 then changes behaviour deliberately, one customer decision at a time (S1 p. 1, p. 4). Changing technology and behaviour at the same time would make it impossible to tell which differences were intended.

## Stakeholders and users

| Who | Role | Interest / pain |
| --- | ---- | --------------- |
| Visitors, mostly on a phone via Instagram | Users | Want to see dishes, prices and hours. The old site is 960 px wide and offline |
| Regular customers | Users | Know the old site; should recognise the content |
| Sammy 'Rocky' Vansteenkiste | Owner, pays the bill | Modern, but nothing may change. Wants it this week |
| Chantal | Works in the shop | Answers the phone, including questions about allergens and hours. Her manual is wrong on most points (AS-IS section 8) |
| Guillermo "Memo" Ramírez | Cook | The only one who knows the allergens and seasonal dishes; no time for screens |
| Zora | Daughter, marketing | Decides on the look; delivers the photos later |
| The team | Agency taking over the site | Needs a trustworthy baseline for spec 2 and sprints 2 and 3 |
| Peter, Yorick, Mathias | Facilitators | Answer questions on behalf of the customer; check the Definition of done |

## Current situation

The old site has three public pages. The full description, with a source per rule, is in AS-IS section 2. The rules below were confirmed again in the source for this document.

```mermaid
flowchart LR
    home["Home"]
    contact["Contact"]
    subgraph menu["Menu page"]
        t["Taco's (cat 1)"]
        q["Quesadilla's (cat 6)"]
        d["Dessert's (cat 4)"]
        dr["Dranken (cat 5)"]
        b["Burrito's (cat 3)"]
        s["Search results"]
    end
    crash["Error page"]
    nav(["Navigation, on every page"])
    nav -->|Home| home
    nav -->|"MENU, Taco's"| t
    nav -->|"Quesadilla's"| q
    nav -->|"Burrito's"| d
    nav -->|Desserts| crash
    nav -->|Dranken| dr
    nav -->|"Contact & bestellen"| contact
    url(["Typed address only"]) --> b
    box(["Search box on the menu page"]) --> s
```

The Burrito's link opens the desserts, the Desserts link crashes, and the burritos can only be reached by typing the address.

**Menu**

| Rule | Source |
| ---- | ------ |
| No category, or an empty one, shows Taco's | [Menu.aspx.vb:12-13](../../../OLD/src/wwwroot/Menu.aspx.vb#L12-L13) |
| A whole number selects a category by id; any other text selects it by name, ignoring case (`dranken` works) | [Menu.aspx.vb:18-30](../../../OLD/src/wwwroot/Menu.aspx.vb#L18-L30) |
| The page title is the category name from the database | [Menu.aspx.vb:32](../../../OLD/src/wwwroot/Menu.aspx.vb#L32) |
| Dishes are sorted by `Volgorde`; a dish is hidden only when its name contains `(oud)` | [Menu.aspx.vb:34-41](../../../OLD/src/wwwroot/Menu.aspx.vb#L34-L41) |
| A dish shows photo, name, one pepper per point of `Pikant`, description and price | [Menu.aspx.vb:43-53](../../../OLD/src/wwwroot/Menu.aspx.vb#L43-L53), [Menu.aspx.vb:76-86](../../../OLD/src/wwwroot/Menu.aspx.vb#L76-L86) |
| A category without products shows "Geen producten gevonden. Bel ons!" | [Menu.aspx.vb:57-59](../../../OLD/src/wwwroot/Menu.aspx.vb#L57-L59) |
| Fixed text below the menu: "Alle prijzen incl. BTW. Prijzen kunnen wijzigen. Foto's zijn sfeerbeelden. Allergieën? Vraag het aan onze medewerkers." | [Menu.aspx:46-49](../../../OLD/src/wwwroot/Menu.aspx#L46-L49) |

**Prices**: cents excluding VAT / 100 × 1.06, rounded to 1 decimal with exact halves to the even digit, shown as `€ 8,00`. The rule exists only in `NachoLogic.dll` ([NachoLogic.md](../../../OLD/NachoLogic.md), section 3). Running the original DLL on the backup's values gives the prices in the AS-IS 2.3 table: 22 dishes shown, 4 not shown.

**Search**: finds the typed text anywhere in the name or description of all 26 products, ignoring case but not accents, in id order. It lists name and price only, under "Zoekresultaten voor: …" ([Menu.aspx.vb:64-74](../../../OLD/src/wwwroot/Menu.aspx.vb#L64-L74)). An empty search lists all 26.

**Allergens**: stored per product, never shown. The only mention is the fixed text above.

**Opening hours and contact details**

| Where | What it shows | Source |
| ----- | ------------- | ------ |
| Home, header | "Open: di-zo 11u30 - 22u" | [NachoDB_backup.sql:162](../../../OLD/src/db/NachoDB_backup.sql#L162), [Default.aspx.vb:15](../../../OLD/src/wwwroot/Default.aspx.vb#L15) |
| Home, label | "NU OPEN!" from 18:00 to 23:00 every day, otherwise "Nu gesloten" | [PizzaHelper.vb:22-25](../../../OLD/src/wwwroot/App_Code/PizzaHelper.vb#L22-L25), [Default.aspx.vb:19-23](../../../OLD/src/wwwroot/Default.aspx.vb#L19-L23) |
| Menu, header | "Open van dinsdag tot zondag, 11u30 - 21u" | [Menu.aspx:21-22](../../../OLD/src/wwwroot/Menu.aspx#L21-L22) |
| Contact, table | Mon closed; Tue-Thu 11u30 - 21u; Fri 11u30 - 22u; Sat-Sun 12u - 22u; "Feestdagen: zie Facebook" | [Contact.aspx:50-58](../../../OLD/src/wwwroot/Contact.aspx#L50-L58) |
| Contact | Leieboord 7, 8500 Kortrijk, "(op wandelafstand van de Leieboorden!)" | [Contact.aspx:41-44](../../../OLD/src/wwwroot/Contact.aspx#L41-L44) |
| Every page | Phone 056 00 00 00 | [Default.aspx:24](../../../OLD/src/wwwroot/Default.aspx#L24), [Menu.aspx:23](../../../OLD/src/wwwroot/Menu.aspx#L23), [Contact.aspx:22](../../../OLD/src/wwwroot/Contact.aspx#L22) |

**Addresses**: `/Default.aspx`, `/Menu.aspx` with an optional `?cat=`, and `/Contact.aspx` ([Default.aspx:28-34](../../../OLD/src/wwwroot/Default.aspx#L28-L34)).

**News ticker and visitor counter**, both on home: the ticker scrolls the text "NIEUW: Quesadilla met ananas!! Kom proeven!" from the database ([Default.aspx:38](../../../OLD/src/wwwroot/Default.aspx#L38), [NachoDB_backup.sql:164](../../../OLD/src/db/NachoDB_backup.sql#L164)). The counter adds one per new visitor session on any page, is saved in a file, and stands at 48213 ([Global.asax:7-20](../../../OLD/src/wwwroot/Global.asax#L7-L20), [teller.txt](../../../OLD/src/wwwroot/App_Data/teller.txt)). A session ends after 600 minutes without activity ([web.config:33](../../../OLD/src/wwwroot/web.config#L33)).

**Home** also shows a welcome text, a photo of Memo and a "Taco van de week" ([Default.aspx:42-64](../../../OLD/src/wwwroot/Default.aspx#L42-L64)).

## Requirements from the brief

`Covered in` is checked against the brief again before this phase closes.

| # | Requirement | Source | Covered in |
| - | ----------- | ------ | ---------- |
| 1 | Move the old behaviour to new technology unchanged, faults included; fix faults and process customer wishes afterwards | S1 p. 1, p. 2 | Desired outcome; Scope |
| 2 | Same dishes, prices and rules | S1 p. 2 | Current situation; Success criteria 1-2 |
| 3 | First record in an as-is spec how the old site shows menu, prices, allergens and opening hours, including rules found only in code, database or DLL | S1 p. 2, p. 3 | Current situation (AS-IS section 2) |
| 4 | Every behaviour rule in the as-is refers to a source (file or table) | S1 p. 3 | Current situation; Existing faults and crashes |
| 5 | Spec 1 refers to the as-is spec | O p. 4 | Current situation |
| 6 | Faults come along, such as the Burrito's link and dishes that no longer belong on the menu, and are listed as known faults | S1 p. 2 | Existing faults and crashes |
| 7 | Crashes are not rebuilt: describe each as a bug and show what the code intended | S1 p. 2 | Existing faults and crashes |
| 8 | Where the desserts page crashes, the new site shows the desserts | S1 p. 2 | Existing faults and crashes, C1 |
| 9 | Menu data (dishes, prices, allergens, what is on the menu) goes into a data file, for example JSON | S1 p. 2 | Scope |
| 10 | The menu is the most important page and is certainly included | S1 p. 2 | Scope; Key scenarios |
| 11 | Works well on a phone | S1 p. 2 | Success criteria |
| 12 | Dutch only | S1 p. 2 | Constraints |
| 13 | No video and no music | S1 p. 2 | Scope (out) |
| 14 | The look may be completely new; Zora decides | S1 p. 2 | Constraints |
| 15 | The sombrero and Comic Sans go | S1 p. 1, p. 2 | Scope (out) |
| 16 | The news ticker, visitor counter and Google map may go | S1 p. 2 | Scope: allowed, not required; they stay as they are now |
| 17 | Zora delivers photos later; use placeholders for now | S1 p. 2 | Scope |
| 18 | Zora's wish: like the coffee bar site in Ghent, with big photos | S1 p. 1 | Ideas for design |
| 19 | It is tested, certainly the prices and the menu | S1 p. 2 | Success criteria |
| 20 | Out of scope and ignored: admin, security, the order form on the contact page | S1 p. 3 | Scope (out) |
| 21 | Out of scope: an admin page with login | S1 p. 2, p. 3 | Scope (out) |
| 22 | Out of scope: the overview of phone orders in `/Admin_Oud.aspx` | S1 p. 3 | Scope (out) |
| 23 | Getting the complete old site running again is not needed; reading, decompiling and testing parts is allowed | O p. 3, S1 p. 3 | Scope (out) |
| 24 | Spec 1 does not need the meeting minutes; do not wait for them | S1 p. 3 | Constraints |
| 25 | Do not simply translate the old code: spec 1 deliberately describes which behaviour moves over | S1 p. 4 | Current situation; Risks |
| 26 | Spec 1 describes the old behaviour with the known faults and crashes | S1 p. 3 | Existing faults and crashes |
| 27 | Everything runs locally; Azure, hosting and deployment are excluded | O p. 1, S1 p. 2 | Constraints |
| 28 | Data is stored locally, in a file or local database | O p. 1 | Constraints |
| 29 | Keep the architecture as simple as possible, with one application | O p. 1 | Constraints |
| 30 | No authentication and no user management | O p. 1 | Scope (out) |
| 31 | Payment and e-mail are mocks | O p. 1 | n/a in spec 1: it has neither |
| 32 | The team chooses the technology within those limits | O p. 1 | Constraints (decided in design) |
| 33 | No secrets in the code or the repo | S1 p. 3 | Constraints; Risks; Success criteria 7 |
| 34 | Nothing is changed directly in the code: every change, including a build fix, goes through a spec or a task in a spec. Merge through git branches | O p. 2, S1 p. 3 | Constraints |
| 35 | Split each sprint into small specs; agree on a shared model or data file before building and do not change it during building | O p. 2 | Constraints |
| 36 | Record every decision with its reason | O p. 4 | Q&A log; Existing faults and crashes |
| 37 | The old code is not modified | O p. 4 | Constraints |
| 38 | Sammy wants it this Friday, or today | S1 p. 1 | Constraints |
| 39 | Sammy's complaints: broken menu, slow, down on Fridays, € 0,80 taco, wrong hours, outdated menu | S1 p. 1 | Business problem; Existing faults and crashes |
| 40 | Spec 2: faults disappear, simple home page, menu with allergens, correct hours, all as the customer wants | S1 p. 3 | Scope (out) |
| 41 | Spec 2: the site checks prices in the data file and never shows an impossible price, and that is tested | S1 p. 3 | Scope (out) |
| 42 | Spec 2: decisions refer to the minutes, and the test cases from the minutes are automated | S1 p. 3 | Scope (out) |
| 43 | Sprint work: main spec after spec 2, a retro in `specs/retro.md`, the choice of a spec-driven framework, AI limits | O p. 2-4, S1 p. 3 | n/a: process of the sprint, not part of this feature |

## Existing faults and crashes

"Run" means checked for this document: prices with the original DLL, category and search queries with the original SQL text on SQL Server 2022 with the backup's data. The live server's collation is unknown; the default was used.

**Crashes**: not rebuilt, the new version shows what the code intended (S1 p. 2).

| # | Type | What happens today | Source | What the new version does |
| - | ---- | ------------------ | ------ | ------------------------- |
| C1 | crash | The Desserts link (`cat=desserts`) gives "Object reference not set": the category is called `Dessert's` | [Menu.aspx.vb:25-32](../../../OLD/src/wwwroot/Menu.aspx.vb#L25-L32), [menu_desserts.html](../../../OLD/src/wayback/menu_desserts.html); run | Shows the desserts. Decided by the brief |
| C2 | crash | A category name with an apostrophe (`cat=burrito's`) breaks the SQL query | [Menu.aspx.vb:25](../../../OLD/src/wwwroot/Menu.aspx.vb#L25); run | Shows that category, as the lookup by name intended |
| C3 | crash | An unknown category crashes like C1: `2` (removed Nacho's), `0`, `-1`, `99`, a space, `4,4`, any other text that is not a category name, such as `burritos` | [Menu.aspx.vb:18-32](../../../OLD/src/wwwroot/Menu.aspx.vb#L18-L32); run | Shows "Geen producten gevonden. Bel ons!", the old code's own message for a menu without products, without a category title. Also for `2`, a category removed in 2014 |
| C4 | crash | Searching for text with an apostrophe (`nacho's`, `memo's`) breaks the SQL query | [Menu.aspx.vb:66](../../../OLD/src/wwwroot/Menu.aspx.vb#L66); run | Searches for that text. `memo's` finds the birria and the flan; `taco's` finds nothing |
| C5 | crash | Searching for text with `<` followed by a letter is refused with an error page, although the config meant to allow it | [web.config:31-32](../../../OLD/src/wwwroot/web.config#L31-L32); tested in AS-IS section 8 | Searches for that text and shows it as plain text |
| C6 | crash | Parallel visitors share one database connection and get errors; probably the Friday outages. On home the hours then silently stay empty | [DB.vb:12-23](../../../OLD/src/wwwroot/App_Code/DB.vb#L12-L23), [DB.vb:47-54](../../../OLD/src/wwwroot/App_Code/DB.vb#L47-L54); tested in AS-IS section 6 | Parallel visitors all get the page |
| C7 | crash | In December the snow script replaces every public page with 40 asterisks | [kevin.js:14-20](../../../OLD/src/wwwroot/js/kevin.js#L14-L20); tested in AS-IS section 4 | The page stays visible and it snows in December: 40 asterisks at random places, as the code intended |
| C8 | crash | A product without a price would crash its menu page and any search that finds it. No product in the backup lacks one | [Menu.aspx.vb:45](../../../OLD/src/wwwroot/Menu.aspx.vb#L45), [Menu.aspx.vb:70](../../../OLD/src/wwwroot/Menu.aspx.vb#L70) | Does not occur: the data file has a price for all 26 products. Checking prices is spec 2 (S1 p. 3) |

**Known faults**: carried over unchanged (S1 p. 2), except where the brief itself removes or renews something (F18-F21).

| # | Type | What happens today | Source | What the new version does |
| - | ---- | ------------------ | ------ | ------------------------- |
| F1 | fault | The Burrito's link opens the desserts (`cat=4`) | [Default.aspx:31](../../../OLD/src/wwwroot/Default.aspx#L31) and the same link in Menu and Contact | Same |
| F2 | fault | No link leads to the burritos; only the address with `cat=3` (or C2) does | [Default.aspx:28-34](../../../OLD/src/wwwroot/Default.aspx#L28-L34) | Same |
| F3 | fault | `Actief` is ignored: lengua, agua de jamaica and flor de calabaza are off the menu but still shown | [Menu.aspx.vb:34](../../../OLD/src/wwwroot/Menu.aspx.vb#L34), [NachoDB_backup.sql:40](../../../OLD/src/db/NachoDB_backup.sql#L40) | Same; `Actief` is kept in the data file |
| F4 | fault | Other dishes that no longer belong on the menu are shown, such as the margarita "alleen ter plaatse" ("Er is geen ter plaatse") | [NachoDB_backup.sql:84](../../../OLD/src/db/NachoDB_backup.sql#L84), S1 p. 1 | Same |
| F5 | fault | Broken accents: `Quesadilla con piÃ±a`, `Quesadilla de champiÃ±ones`. Searching `piña` finds nothing | [NachoDB_backup.sql:87-88](../../../OLD/src/db/NachoDB_backup.sql#L87-L88); run | Same |
| F6 | fault | The dessert page is titled "Dessert's" | [NachoDB_backup.sql:31](../../../OLD/src/db/NachoDB_backup.sql#L31) | Same |
| F7 | fault | Allergens are in the data but never shown, and the data is uncertain (`gluten?`, `alles`) | [Menu.aspx.vb:47-53](../../../OLD/src/wwwroot/Menu.aspx.vb#L47-L53), AS-IS 2.4 | Same; the raw text is kept in the data file and not shown |
| F8 | fault | Home, menu and contact show different opening hours | Current situation | Same three texts |
| F9 | fault | "NU OPEN!" follows 18:00-23:00 every day, also on Monday, and says closed at lunch | [PizzaHelper.vb:22-25](../../../OLD/src/wwwroot/App_Code/PizzaHelper.vb#L22-L25) | Same |
| F10 | fault | Search also lists `(oud)` dishes, inactive dishes and the removed Nacho's | [Menu.aspx.vb:66](../../../OLD/src/wwwroot/Menu.aspx.vb#L66); run | Same |
| F11 | fault | Search shows prices without VAT in whole euros (birria € 8, on the menu € 9,00), while the page says "incl. BTW" | [Menu.aspx.vb:70](../../../OLD/src/wwwroot/Menu.aspx.vb#L70); run | Same |
| F12 | fault | A search without results shows only the title, no message | [Menu.aspx.vb:68-73](../../../OLD/src/wwwroot/Menu.aspx.vb#L68-L73) | Same |
| F13 | fault | `%`, `_` and `[` act as wildcards in search: `%` and `_` list everything, `[` nothing | [Menu.aspx.vb:66](../../../OLD/src/wwwroot/Menu.aspx.vb#L66); run | Same |
| F14 | fault | 6% VAT on everything, also on beer and the margarita | [NachoLogic.md](../../../OLD/NachoLogic.md) section 3 | Same |
| F15 | fault | Any price in the data is shown, however impossible (the € 0,80 taco) | [Menu.aspx.vb:45-52](../../../OLD/src/wwwroot/Menu.aspx.vb#L45-L52) | Same; the price check is spec 2 (S1 p. 3). The € 0,80 itself is not in the backup |
| F16 | fault | "Taco van de week" is a random taco on every load (a random product id from 1 to the number of tacos), and can be an `(oud)` or inactive one | [Default.aspx.vb:25-40](../../../OLD/src/wwwroot/Default.aspx.vb#L25-L40), [index.html:38](../../../OLD/src/wayback/index.html#L38) | Same |
| F17 | fault | Home waits 1.5 seconds on purpose, for the sombrero animation | [Default.aspx.vb:11-13](../../../OLD/src/wwwroot/Default.aspx.vb#L11-L13) | Same: the wait stays, although the sombrero goes |
| F18 | fault | Home loads a 10.4 MB image, shown at 300 × 220 | [Default.aspx:44](../../../OLD/src/wwwroot/Default.aspx#L44) | Gone: photos become placeholders (S1 p. 2) |
| F19 | fault | All product photos are missing | [README_KEVIN.txt:33](../../../OLD/src/wwwroot/README_KEVIN.txt#L33) | Placeholders (S1 p. 2) |
| F20 | fault | The music player is dead (Flash) and the map no longer loads | [Default.aspx:47-50](../../../OLD/src/wwwroot/Default.aspx#L47-L50), [web.config:18](../../../OLD/src/wwwroot/web.config#L18) | Player gone (S1 p. 2). The map box shows what the old script shows when the map does not load, "Kaart kon niet geladen worden." ([kevin.js:39-41](../../../OLD/src/wwwroot/js/kevin.js#L39-L41)), without contacting Google |
| F21 | fault | Fixed width of 960 px, unusable on a phone | [style.css:14-15](../../../OLD/src/wwwroot/css/style.css#L14-L15) | Works on a phone (S1 p. 2) |
| F22 | fault | Right-clicking is blocked with a copyright message | [kevin.js:31-35](../../../OLD/src/wwwroot/js/kevin.js#L31-L35) | Same |
| F23 | fault | The footer says "Beste bekeken in Internet Explorer 8 op 1024x768" and "© 2011", and credits Kevin with an e-mail link | [Default.aspx:69-72](../../../OLD/src/wwwroot/Default.aspx#L69-L72) | Same |
| F24 | fault | Scrolling text in the browser's status bar on home. Current browsers ignore it | [kevin.js:22-28](../../../OLD/src/wwwroot/js/kevin.js#L22-L28) | Nothing to build: it has no visible effect |

Faults in the admin, the discounts, the order form and security are out of scope (S1 p. 3); AS-IS sections 3 and 7 describe them.

## Desired outcome

- The site works again, on a phone too, with the dishes, prices, texts and rules of the old one.
- The menu data sits in one readable file instead of a database and a DLL without source code.
- Every old rule and fault is documented and covered by a test where it concerns menu or prices, so spec 2 can change each one deliberately.

## Success criteria

The measure is the old site: there are no new performance targets. Phone use (5) is the brief's own addition.

| # | Criterion | How we measure it |
| - | --------- | ----------------- |
| 1 | The five category pages show exactly the 22 dishes of AS-IS 2.3, in that order, with the same name, description, peppers and price | Automated test against the AS-IS 2.3 table |
| 2 | The price rule gives the same result as the DLL, including 250 cents → € 2,60 | Automated test with values from the original DLL |
| 3 | Every carried-over fault on home, menu, prices, search and hours behaves as listed | One automated test per fault F1-F17, as far as it can be observed in the site |
| 4 | Every crash C1-C7 shows its decided outcome, no error page | One automated test per crash; C6 by repeating the AS-IS section 6 test, 400 requests by 8 users at once, with 0 errors |
| 5 | Usable on a phone | On a phone-sized screen (checked at 360 px), no page scrolls sideways and every link can be tapped |
| 6 | The old addresses work | `/Default.aspx`, `/Contact.aspx` and `/Menu.aspx` with every `cat` value in this document give the described page |
| 7 | No secrets and no customer data in the new code or data file | Check before merging |
| 8 | Nothing differs from the old site except the outcomes decided in this document | Review of the new site against AS-IS and the tables above finds no other difference |

## Key scenarios

1. As a visitor on a phone, I want to open the menu and see dishes with prices, so that I can decide what to order.
2. As a visitor, I want to switch between categories, so that I find what I feel like. (The Burrito's link still shows desserts: F1.)
3. As a visitor, I want the Desserts link to show the desserts, so that I no longer get an English error. (C1)
4. As a visitor, I want to search for a dish or ingredient, so that I find it without browsing.
5. As a visitor, I want to see the opening hours, address and phone number, so that I can come by or call.
6. As a team member, I want the menu data in one file and every known fault listed, so that spec 2 can change them one by one.
7. As a team member, I want to change a dish in the data file and see it on the menu, so that menu changes need no code change.
8. As a visitor who opens an unknown category, I want to see "Geen producten gevonden. Bel ons!", so that I am not stuck on an error page. (C3)
9. As a visitor in December, I want to see the snow over a page that stays usable, so that I can still read the menu. (C7)

## Scope

**In scope**
- Home: welcome text, opening hours, open/closed label, phone number, "Taco van de week", news ticker, visitor counter, the 1.5 second wait
- Menu: five categories, dishes, peppers, prices, fixed texts, search
- Contact: address, phone number, opening hours, the map box with its fallback text
- The navigation and the old addresses, with their known faults
- All texts as they are, including the link "Contact & bestellen" and the sentence on home about the online order form; both lead to the contact page
- Footer, right-click block and December snow
- A data file with all 26 products and 5 categories, including `(oud)` and inactive dishes, the removed Nacho's, the raw allergen text, `Actief` and the broken accents
- Photo placeholders
- A new look that works on a phone
- Automated tests, certainly for menu and prices

**Out of scope**
- Everything in spec 2: fixing the known faults, showing allergens, correct hours, removing old dishes, price checks, test cases from the minutes
- Order form on the contact page with its heading and instructions, admin, login, phone orders, discounts, security repairs to the old site
- Sombrero, Comic Sans, music, video
- Other languages, e-mail, payment, hosting and deployment
- Getting the old site running again

## Constraints and assumptions

- **Constraint**: runs locally, one application, as simple as possible, data in a local file. The technology is chosen in design.
- **Constraint**: the site is in Dutch only.
- **Constraint**: Zora decides on the look, based on the design prototypes. No Comic Sans, no sombrero.
- **Constraint**: the old code in `OLD/src` is not modified.
- **Constraint**: no secrets or customer data go into the new code. Kevin's e-mail address in the footer is existing public page text.
- **Constraint**: every change goes through a spec or task, and is merged through a git branch.
- **Constraint**: the shape of the menu data file is fixed in design before building, because spec 2 and sprint 2 build on it.
- **Constraint**: sprint 1 ends at 12:00 and spec 1 has to be built before spec 2 can start. It does not wait for the meeting minutes.
- **Assumption**: the October 2026 backup is the menu as the live site showed it. Zora's saved dessert page from 14 October matches it.
- **Assumption**: AS-IS is correct for the rules this document does not trace to the source itself.
- **Assumption**: "now" for the open/closed label is Belgian time, like the server in the cellar.
- **Assumption**: spec 1 is not shown to real customers, because it runs locally and spec 2 follows straight away.

## Risks

| Risk | Impact | Mitigation |
| ---- | ------ | ---------- |
| Someone, or the AI, "helpfully" fixes a known fault while building | Spec 1 no longer equals the old site, and spec 2 loses its baseline | Tests that pin the faults; faults listed by number |
| The old code is translated line by line | Crashes and SQL problems come along | Build from this document, not from the VB code |
| Price rounding differs in the new technology (1 decimal, halves to even) | Wrong prices on the menu | Tests on all 22 visible prices and on DLL values (criteria 1 and 2) |
| An encoding step "corrects" the broken accents | The menu and search no longer equal the old site | Store the names as shown today, with a test on both (F5) |
| Spec 1 reaches customers | Slow home page, wrong hours, a promised order form that is not there, dishes that do not exist, no allergen information | Local only, until spec 2 is done |
| The GitHub repository is **public** and `OLD/src` holds passwords and customer data (AS-IS section 7) | Breaks "no secrets in the repo"; possible privacy problem | Nothing from it is copied into the new code. Repository visibility is the owner's action, outside this feature |
| Zora rejects the look late | Rework | Show prototypes in the design phase |

## Ideas for design

- Data file in JSON. Keep the price as cents excluding VAT, so the old price rule stays visible and testable.
- Big photos, like the coffee bar site in Ghent (Zora, S1 p. 1). Which site that is, is unknown.
- Make the clock replaceable, so the open/closed label can be tested at 17:59, 18:00, 22:59 and 23:00.
- Keep each known fault in one recognisable place, so spec 2 can change it easily.
- Keep the old `?cat=` values as the menu's parameter, so the link faults can be reproduced and tested.
- The visitor counter can be a local file, as in the old site.

## Open questions

None.

## Q&A log

| Date | Question | Answer |
| ---- | -------- | ------ |
| 2026-12-10 | Feature name, and which part of sprint 1 does it cover? | `1-modernization`, spec 1 only. Feature folders get an index prefix. The brief is `00_Opdracht.pdf` and `01_Sprint1_Modernisering.pdf` (user) |
| 2026-12-10 | How closely does the new site follow the old one? | "The new site should (per spec 1) work exactly as the old one." (user) |
| 2026-12-10 | Which pages? | Home, Menu and Contact, without the order form |
| 2026-12-10 | Does "as-is" also cover the look (960 px, Comic Sans, sombrero, broken product images)? | No: follow the brief. New look that works on a phone, no Comic Sans or sombrero, photo placeholders (user, when merging the two discovery documents). **Replaces** the earlier answer to keep the old look in spec 1 and redesign in spec 2 |
| 2026-12-10 | Does the 1.5 second wait on home go? | No, it stays as a known fault (user, when merging). **Replaces** the earlier answer not to port it. The 10.4 MB image does go, because photos become placeholders |
| 2026-12-10 | What does an unknown category show? | The old code's own "Geen producten gevonden. Bel ons!", without a title. No extra name matching beyond `desserts` and the real names |
| 2026-12-10 | Desserts and burritos? | `cat=desserts` shows the desserts, titled "Dessert's". The Burrito's link keeps opening the desserts, and no link leads to the burritos |
| 2026-12-10 | Menu search? | Moves over with its faults: all products, prices without VAT in whole euros |
| 2026-12-10 | "Taco van de week"? | Moves over, faults included |
| 2026-12-10 | Opening hours? | All versions move over exactly, including the "NU OPEN!" rule |
| 2026-12-10 | Allergens? | The raw text goes into the data file unchanged and is not shown |
| 2026-12-10 | Broken accents? | They stay broken, as a known fault |
| 2026-12-10 | Other extras (ticker, counter, map, right-click block, snow, music)? | "Take all of it over as is as possible" and "build the site as it is now" (user). They stay, except what the brief removes (music, sombrero). The map box shows its fallback text. Snow no longer wipes the page, because that is a crash |
| 2026-12-10 | Texts that point to the order form? | They stay. Only the form itself is left out, by the brief |
| 2026-12-10 | Do the old addresses keep working? | Yes |
| 2026-12-10 | Success criteria: price tests, targets of 360 px and 50 parallel requests? | All 22 menu prices are tested. "Again, as is" (user): no new targets, the old site is the measure. Working on a phone stays, because the brief requires it (S1 p. 2); 360 px is only the width we check at. Parallel visitors stay covered as crash C6, with the test that made the old code fail |
| 2026-12-10 | Public repository, approval of the look? | The repository is recorded as a risk, not as part of this feature. The look follows the brief and is judged in design |
| 2026-12-10 | Where does the as-is spec live? | In this feature: [as-is.md](as-is.md), a copy with links rewritten |

## Assets

Only the as-is spec is copied into this folder. The rest is linked in place, because it is already in the repository.

| File | What it is |
| ---- | ---------- |
| [00_Opdracht.pdf](../../../00_Opdracht.pdf) | Brief: the assignment, technical limits and rules |
| [01_Sprint1_Modernisering.pdf](../../../01_Sprint1_Modernisering.pdf) | Brief: sprint 1 |
| [as-is.md](as-is.md) | As-is spec of the old site, with sources. Copy of `OLD/AS-IS.md`; change this one, not the original |
| [OLD/NachoLogic.md](../../../OLD/NachoLogic.md) | Analysis of the price and discount DLL |
| [OLD/src/](../../../OLD/src/) | The USB stick: code, database backup, saved pages, manual |
