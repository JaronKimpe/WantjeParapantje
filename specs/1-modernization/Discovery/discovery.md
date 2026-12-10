---
feature: 1-modernization
phase: discovery
status: in-progress
updated: 2026-12-10
---

# Modernization (Spec 1): Discovery

## Summary

Nacho Average Taco's 2011 website is offline (the cellar server is broken) and nobody knows exactly what it does. Before anything changes, we rebuild the three public pages (Home, Menu and Contact without the order form) on a new tech stack, **as-is in behaviour and look**. That means the same dishes, prices, rules, opening hours, 960 px layout, Comic Sans, sombrero and extras, with every known fault kept and documented. There are three exceptions. Crashes show what the code intended: desserts, the empty-category message, and snow that no longer wipes the page. The menu data comes from a data file. The deliberate slowness is gone. Owner Sammy and the team get a faithful, tested baseline, so that spec 2 (a separate feature) can fix faults and apply the customer's wishes as traceable changes. We know it worked when every rule and fault traces to [as-is.md](as-is.md) with a test or written check, and automated tests confirm all 22 visible menu prices and the search prices.

## Business problem

Nacho Average Taco's website is offline: the server in Kevin's cellar is broken, and the site cannot be redeployed as it was ([Opdracht, p. 3](../../../00_Opdracht.pdf#page=3)). It was built in 2011 on ASP.NET WebForms with a closed DLL, the source of that DLL is lost, and its builder is unreachable ([as-is §9](as-is.md)). It was slow and went down on Friday evenings ([as-is §6](as-is.md)). The menu is the page that shows what the shop sells.

Sammy wants it modern, but "er mag niks veranderen": regular customers know the site. Nobody, Kevin included, knows exactly what it does. Changing technology and behaviour at the same time would make it impossible to tell which differences were intended, and the customer would not trust the result.

Spec 1 therefore moves the **current site, unchanged**, onto technology the team can run, test and maintain. Spec 2 (a separate feature, fed by the customer meeting notes) then fixes the faults and applies what the customer wants.

## Stakeholders and users

| Who | Role | Interest / pain |
| --- | ---- | --------------- |
| Sammy 'Rocky' Vansteenkiste | Owner, pays | Site offline; "modern, but nothing may change"; menu broken for ~3 years; € 0,80 taco; deadline this Friday |
| Chantal | Works in the shop | Was told by the manual that settings change the site; they don't ([as-is §8](as-is.md)) |
| Memo (Guillermo Ramírez) | Cook | Only person who knows allergens and seasonal dishes; no time for screens |
| Zora | Daughter, socials | Decides the new look (spec 2); no Comic Sans; supplies photos later |
| Visitors / regular customers | Read the menu, prices and hours, mostly on phone via Instagram | Broken menu links, wrong hours, crash page |
| Our team (agency) | Builds spec 1 and spec 2 | Needs a faithful, tested baseline so spec 2's changes are deliberate and traceable |
| Facilitators (Peter, Yorick, Mathias) | Check the Definition of done | Every as-is rule has a source; known faults and crashes are described |

## Current situation

The full as-is, with a source for every rule, is [as-is.md](as-is.md) (copied from `OLD/AS-IS.md`). The DLL is described in [OLD/NachoLogic.md](../../../OLD/NachoLogic.md).

```mermaid
flowchart LR
    V([Visitor]) --> H["Home (Default.aspx)"]
    V --> M["Menu (Menu.aspx?cat=…)"]
    V --> C["Contact (Contact.aspx)"]
    M --> DB[("SQL Server: Categorie, Product, Instelling")]
    H --> DB
    M --> DLL["NachoLogic.dll: price × 1.06, 1 decimal"]
    H --> CLK["Server clock: 'NU OPEN!' 18:00-23:00"]
```

The menu and home pages read the database, prices go through the DLL, and the "open now" label only looks at the server's hour. Opening hours exist in four versions that disagree.

**Menu navigation** ([as-is §2.1](as-is.md)):
- The MENU button and Taco's open the tacos. Quesadilla's opens the quesadillas and Dranken opens the drinks.
- **Burrito's opens the desserts**, titled "Dessert's".
- **Desserts crashes** with "Object reference not set". The code intended category 4, the desserts.
- Burritos are only reachable by typing `?cat=3`.
- Any unknown category also crashes.

**Which dishes** ([as-is §2.2](as-is.md)):
- The menu shows all products of the category, ordered by `Volgorde`, and hides names containing `(oud)`.
- `Actief` is ignored, so 3 inactive dishes still show.
- Each dish shows a photo, its name, one pepper per point of `Pikant`, a description and a price.
- An empty category shows "Geen producten gevonden. Bel ons!".
- Product photos are missing, so every image is broken.

**Prices** ([as-is §2.3](as-is.md)):
- The menu price is `round(PrijsCentExcl / 100 × 1.06, 1 decimal, half-to-even)`, shown as `€ 8,00`.
- The 6% rate applies to everything.
- Search shows `CInt(cents / 100)`, excluding VAT, under "Alle prijzen incl. BTW".

**Allergens** ([as-is §2.4](as-is.md)) are stored as free text and never shown.

**Opening hours** ([as-is §2.5](as-is.md)) exist in four versions:
- Home: the DB setting "di-zo 11u30 - 22u".
- Menu header: "dinsdag tot zondag 11u30 - 21u".
- Contact: a table per day. Holidays say "zie Facebook".
- Home "NU OPEN!": 18:00–23:00 every day, by server clock.

**Extras** ([as-is §4](as-is.md), `OLD/src/wwwroot/js/kevin.js`):
- "Taco van de week" picks a random product on every page load.
- News ticker and visitor counter.
- Flash music player (dead, files missing).
- Google map (dead, shows "Kaart kon niet geladen worden.").
- Blinking sombrero, right-click alert, scrolling status-bar text.
- December snow, which wipes the page through `document.write` after load.

## Desired outcome

The first deliverable is the old public site **rebuilt as-is on a new tech stack, in behaviour and in look**. That covers the same pages, menu, prices, hidden allergens, opening hours, layout and extras, with the same rules and known faults. It differs only where spec 1 has to:

- **Crashes** show what the code intended (Q5, Q6, Q16).
- **Menu data** comes from a data file instead of the database ([Sprint 1, p. 2](../../../01_Sprint1_Modernisering.pdf#page=2)).
- **Things that cannot work any more** are shown the way visitors see them today: no music, and the map's fallback text (Q3).
- **Deliberate slowness** is not rebuilt (Q15).

Every fix, the new look and every customer wish come in spec 2, as deliberate and traceable changes on this baseline.

## Success criteria

| # | Criterion | How we measure it |
| - | --------- | ----------------- |
| 1 | The new stack reproduces the old site's behaviour and look as-is, known faults included. It differs only in the listed exceptions (crashes, data file, dead services, slowness) | Every rule and known fault in spec 1 traces to a source in [as-is.md](as-is.md) and has an automated test or a written check. A review finds no difference that is not on the exception list |
| 2 | Menu and search prices are identical to the old site | Automated tests check all 22 visible menu prices in [as-is §2.3](as-is.md), plus the search price rule `CInt(cents / 100)` (e.g. birria € 8) |

## Key scenarios

1. As a visitor, I want to click Taco's, Quesadilla's or Dranken, so that I see those dishes with the same prices as before.
2. As a visitor, I click Burrito's and get the desserts titled "Dessert's", as on the old site (known fault).
3. As a visitor, I click Desserts and see the desserts instead of an error page (crash fixed to intent).
4. As a visitor, I open `?cat=3` by hand and see the burritos (known fault: no link).
5. As a visitor, I open an unknown category and see "Geen producten gevonden. Bel ons!" instead of an error page (crash fixed).
6. As a visitor, I search the menu and get matches across all products, including `(oud)`, inactive and Nacho's, with prices excluding VAT in whole euros (known fault).
7. As a visitor, I look up the opening hours and see the same four disagreeing versions as before, including "NU OPEN!" at 18:00–23:00 by local clock (known fault).
8. As a visitor, I open the home page and see a random "Taco van de week", which may be an `(oud)` or inactive taco (known fault).
9. As a visitor in December, I see the snow over the page, and the page stays usable (crash-like fault fixed to intent).
10. As the team, I change a dish in the data file and the menu reflects it without a code change.

## Scope

**In scope**
- Public pages Home, Menu (per category and search) and Contact (address, phone, opening hours, map placeholder, without the order form) (Q2).
- The old look: fixed 960 px layout, Comic Sans, sombrero, colours and images, not made responsive (Q14, Q3b, Q3c).
- Every extra, as far as it can still work (Q3):
  - news ticker
  - visitor counter
  - blinking sombrero
  - right-click alert
  - status-bar text
  - "Taco van de week"
  - map, showing its fallback text
  - music player area, with no music
  - December snow, without the page wipe
- Menu, prices and opening hours with every old rule and known fault. Allergens go into the data file as the raw text, but are not shown (Q9).
- Menu data in a data file, including `(oud)`, inactive and category-2 dishes and the broken accents (Q10).
- Broken product images, as today (Q11).

**Out of scope** ([Sprint 1, p. 3](../../../01_Sprint1_Modernisering.pdf#page=3))
- Admin page (`Admin_Oud.aspx`), phone-order overview, price editing, discounts.
- Security and login.
- The order form on the contact page (online ordering is sprint 2).
- Getting the full old site running again.
- The artificial 1.5 s wait and the oversized home image (Q15).
- Fixing faults, the new look and customer changes: that is spec 2.

## Constraints and assumptions

- **Constraint**: everything runs locally, as one application, with data in a file or a local DB. There is no authentication, and mail and payment are mocks ([Opdracht, p. 1](../../../00_Opdracht.pdf#page=1)).
- **Constraint**: menu data (dishes, prices, allergens, what is on the menu) lives in a data file such as JSON ([Sprint 1, p. 2](../../../01_Sprint1_Modernisering.pdf#page=2)).
- **Constraint**: there must be tests, especially for prices and the menu. No secrets may be in the code or the repo, and every code change goes through a spec ([Sprint 1, p. 3](../../../01_Sprint1_Modernisering.pdf#page=3)).
- **Constraint**: spec 1 is built between 10:15 and 10:50 on 2026-12-10.
- **Constraint (accepted deviation from the briefing)**: on the user's decision, spec 1 deliberately keeps several things the briefing settles otherwise: the old look, Comic Sans and the sombrero, a layout that does not work on phones, the ticker, the counter and the map ([Sprint 1, p. 2](../../../01_Sprint1_Modernisering.pdf#page=2)). Spec 2 carries out those briefing decisions.
- **Assumption**: [as-is.md](as-is.md) is correct for the rules it lists. On 2026-12-10 I spot-checked it against `Menu.aspx.vb`, `Default.aspx.vb`, `PizzaHelper.vb`, `Contact.aspx`, `kevin.js` and the `Instelling` table.

## Risks

| Risk | Impact | Mitigation |
| ---- | ------ | ---------- |
| The AI "fixes" faults while porting | Spec 1 is no longer a faithful baseline, and spec 2 cannot show what changed | List every known fault explicitly as required behaviour, and test it |
| Price rounding differs in the new stack (half-to-even, 1 decimal) | Wrong prices on the menu | Tests on all 22 visible menu prices (criterion 2) |
| The broken-accent data gets "corrected" by an encoding step | The menu is no longer faithful | Store the bytes as shown today, and add a test on the two names |
| Spec 1 is not usable on phones, while most visitors use one | A poor experience if spec 1 were ever shown to customers | Spec 1 is a baseline, not a release. Spec 2 makes the site responsive |
| The December snow in the old code wipes the page, and today is in December | A literal port would break every page during the demo | Treat it as a crash and build the intended snow overlay (Q16) |

## Ideas for design

- Store `PrijsCentExcl` in the data file and port the DLL's price formula, instead of storing final prices, so the rule stays testable.
- Keep the old `?cat=` values (1, 3, 4, 5, 6, `desserts`) as the menu's route parameter, so the known link faults can be reproduced and tested.
- Rebuild the old CSS (`OLD/src/wwwroot/css/style.css`) and reuse the old images (`logo.gif`, `sombrero.gif`, `peper.gif`, `achtergrond_tegels.gif`, `memo_grill_HQ.jpg` resized).
- The visitor counter can be a local file, as in the old site.

## Open questions

None. All round-1 questions are answered. Q16 records my own reading of the user's answer to Q3, which the user confirms by approving this document.

## Q&A log

| Date | Question | Answer |
| ---- | -------- | ------ |
| 2026-12-10 | Q1: Feature name? | `1-modernization`, covering spec 1 only. Feature folders get an index prefix so they sort by creation order (rule added to `CLAUDE.md`). |
| 2026-12-10 | Success criteria? | Start by building the site on the new tech stack as-is. Recorded as the desired outcome and success criterion 1. |
| 2026-12-10 | Q14: Does "as-is" cover only behaviour, or also the look? | **Behaviour and look.** The redesign moves to spec 2. |
| 2026-12-10 | Q2: Which pages? | Home, Menu and Contact (without the order form). |
| 2026-12-10 | Q3: Which old extras to rebuild? | "Take all of it over as is as possible." Every extra comes along: ticker, counter, sombrero, right-click alert, status text, taco van de week. Dead services are shown the way visitors see them now: the map's fallback text, and no music. |
| 2026-12-10 | Q3b: Fixed 960 px or responsive? | Exact 960 px layout. |
| 2026-12-10 | Q3c: Keep Comic Sans and the sombrero? | Keep them in spec 1. Spec 2 removes them, per the briefing. |
| 2026-12-10 | Q4: Menu search? | Port it with its faults (all products, price excluding VAT in whole euros). |
| 2026-12-10 | Q5: Unknown category? | Show "Geen producten gevonden. Bel ons!" with no title, instead of crashing. |
| 2026-12-10 | Q6: Desserts? | `?cat=desserts` shows the desserts titled "Dessert's". The Burrito's link keeps opening the desserts, and burritos are only reachable through `?cat=3` (known faults). |
| 2026-12-10 | Q7: Taco van de week? | Port it exactly: a random product id from 1 to the number of taco rows, on every load (known fault). |
| 2026-12-10 | Q8: Opening hours? | Port all four versions exactly. The home text comes from data, the other three are fixed text, as today. |
| 2026-12-10 | Q9: Allergens? | The raw text goes into the data file unchanged and is not shown. The menu keeps "Allergieën? Vraag het aan onze medewerkers." |
| 2026-12-10 | Q10: Broken accents? | Keep them broken, as a known fault. |
| 2026-12-10 | Q11: Product photos? | A broken image, as today. |
| 2026-12-10 | Q12: Where does the as-is spec live? | Copy it into this feature: [as-is.md](as-is.md), with links rewritten. |
| 2026-12-10 | Q15: Deliberate slowness (1.5 s wait, 10.4 MB image)? | Don't port it. Speed is not behaviour that visitors rely on. |
| 2026-12-10 | Q13: Further success criteria? | All 22 menu prices tested (criterion 2). |
| 2026-12-10 | Q16 (my reading of Q3): December snow | The old snow replaces the whole page after load, which makes the site unusable, like a crash. Per the crash rule, the new site shows the intended effect: 40 asterisks over the page, which stays intact. To be confirmed when this document is approved. |

## Assets

| File | What it is |
| ---- | ---------- |
| [as-is.md](as-is.md) | Copy of the pre-made as-is of the legacy site (`OLD/AS-IS.md`), with a source for every rule. This is the as-is spec for the Definition of done |
| [OLD/NachoLogic.md](../../../OLD/NachoLogic.md) | Reverse-engineered description of `NachoLogic.dll` (prices, discounts) |
| [01_Sprint1_Modernisering.pdf](../../../01_Sprint1_Modernisering.pdf) | Sprint 1 briefing, fixed decisions, Definition of done |
| [00_Opdracht.pdf](../../../00_Opdracht.pdf) | Assignment, stakeholders, technical boundaries |
| [OLD/src/](../../../OLD/src/) | Legacy source, DB backup, wayback pages, manual |
