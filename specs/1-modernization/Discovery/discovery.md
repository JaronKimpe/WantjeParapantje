---
feature: 1-modernization
phase: discovery
status: in-progress
updated: 2026-12-10
---

# Modernization (Spec 1): Discovery

## Summary

_Written last._

## Business problem

Nacho Average Taco's website is offline: the server in Kevin's cellar is broken, and the site cannot be redeployed as it was ([Opdracht, p. 3](../../../00_Opdracht.pdf#page=3)). Even before that, it was built in 2011 on ASP.NET WebForms with a closed DLL, looked dated, did not work on phones (fixed 960 px layout), was slow and went down on Friday evenings ([AS-IS §6](../../../OLD/AS-IS.md)). Most visitors come from Instagram, on their phone ([Sprint 1, p. 2](../../../01_Sprint1_Modernisering.pdf#page=2)), and the menu is the page that shows what the shop sells.

Sammy wants it modern, but "er mag niks veranderen": regular customers know the site. Nobody, Kevin included, knows exactly what the site does. Changing technology and changing behaviour at the same time would make it impossible to tell which differences were intended.

Spec 1 therefore moves the **current behaviour, unchanged**, onto new technology with a new look: same dishes, same prices, same rules, same known faults. Only crashes are not rebuilt. Spec 2 (a separate feature, fed by the customer meeting minutes) then fixes the faults and adds what the customer wants.

## Stakeholders and users

| Who | Role | Interest / pain |
| --- | ---- | --------------- |
| Sammy 'Rocky' Vansteenkiste | Owner, pays | Wants a modern site that does not change; menu page broken for ~3 years; € 0,80 taco; deadline "this Friday" |
| Chantal | Works in the shop, enters data | Was told by the manual that settings change the site; they don't ([AS-IS §8](../../../OLD/AS-IS.md)) |
| Memo (Guillermo Ramírez) | Cook | Only person who knows allergens and seasonal dishes; no time for screens |
| Zora | Daughter, socials/marketing | Decides the new look; no Comic Sans; big photos; supplies photos later |
| Visitors / regular customers | Read the menu, prices and hours, mostly on phone via Instagram | Broken menu links, wrong hours, crash page |
| Our team (agency) | Builds spec 1 and spec 2 | Needs a faithful, tested baseline so spec 2's changes are deliberate and traceable |
| Facilitators (Peter, Yorick, Mathias) | Check the Definition of done | Every as-is rule has a source; known faults and crashes are described |

## Current situation

The full as-is is [OLD/AS-IS.md](../../../OLD/AS-IS.md), with a source for every rule; the DLL is described in [OLD/NachoLogic.md](../../../OLD/NachoLogic.md). The parts that matter for spec 1:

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

The menu and home pages read the database; prices go through the DLL; the "open now" label only looks at the server's hour. Opening hours exist in four disagreeing versions.

**Menu navigation** ([AS-IS §2.1](../../../OLD/AS-IS.md)): MENU button and Taco's → tacos; Quesadilla's → quesadillas; **Burrito's → desserts** (titled "Dessert's", known fault); **Desserts → crash** "Object reference not set" (bug; code intended category 4 = desserts); Dranken → drinks; burritos only via `?cat=3` typed by hand; any unknown category also crashes.

**Which dishes** ([AS-IS §2.2](../../../OLD/AS-IS.md)): all products of the category by `Volgorde`; hide names containing `(oud)`; `Actief` is ignored, so 3 inactive dishes still show (known fault); photo, name, one pepper per `Pikant`, description, price; empty category → "Geen producten gevonden. Bel ons!".

**Prices** ([AS-IS §2.3](../../../OLD/AS-IS.md)): `round(PrijsCentExcl / 100 × 1.06, 1 decimal, half-to-even)`, shown as `€ 8,00` (Brazilian currency format with `R$` → `€`). 6 % on everything, including beer and margarita. Search shows a different price: `CInt(cents / 100)` excl. VAT, under "Alle prijzen incl. BTW". Full price table of all 26 products in AS-IS §2.3.

**Allergens** ([AS-IS §2.4](../../../OLD/AS-IS.md)): stored as messy free text, **never shown**; menu says "Allergieën? Vraag het aan onze medewerkers."

**Opening hours** ([AS-IS §2.5](../../../OLD/AS-IS.md)): home = DB setting "di-zo 11u30 - 22u"; menu header = fixed "dinsdag tot zondag 11u30 - 21u"; contact = per-day table (Mon closed, Tue-Thu 11u30-21u, Fri 11u30-22u, Sat-Sun 12u-22u, holidays "zie Facebook"); home "NU OPEN!" label = 18:00-23:00 every day by server clock (from a pizzeria tutorial).

**Home page extras** ([AS-IS §4](../../../OLD/AS-IS.md)): "Taco van de week" = random product id 1..(number of taco rows), new on every load, can pick `(oud)` and inactive tacos; news ticker, visitor counter, Flash music player, Google map, December snow, right-click block.

## Desired outcome

_To be settled in round 1._ Working hypothesis: a new, mobile-friendly, locally running site in Dutch, with a new look, that shows exactly the same menu, prices, (non-)allergens and opening hours as the old site, including its known faults, with menu data in a data file, and without crashes.

## Success criteria

_To be settled in round 1._

| # | Criterion | How we measure it |
| - | --------- | ----------------- |
| 1 |           |                   |

## Key scenarios

_To be settled in round 1._

## Scope

**In scope** (draft)
- Public pages: home, menu per category (and search?), contact page without the order form.
- Menu, prices, allergens (as data) and opening hours, with every old rule and known fault.
- Menu data in a data file instead of a database.

**Out of scope** ([Sprint 1, p. 3](../../../01_Sprint1_Modernisering.pdf#page=3))
- Admin page (`Admin_Oud.aspx`), phone-order overview, price editing, discounts.
- Security and login.
- Order form on the contact page (online ordering is sprint 2).
- Getting the full old site running again.
- Fixing faults and customer changes: that is spec 2.

## Constraints and assumptions

- **Constraint**: runs locally, one application, data in a file or local DB, no auth, mail/payment are mocks ([Opdracht, p. 1](../../../00_Opdracht.pdf#page=1)).
- **Constraint**: mobile-first (Instagram traffic), Dutch only, no video or music; new look decided by Zora; sombrero and Comic Sans go; placeholders for photos ([Sprint 1, p. 2](../../../01_Sprint1_Modernisering.pdf#page=2)).
- **Constraint**: menu data (dishes, prices, allergens, what is on the menu) lives in a data file such as JSON ([Sprint 1, p. 2](../../../01_Sprint1_Modernisering.pdf#page=2)).
- **Constraint**: tests are required, especially for prices and the menu; no secrets in code or repo; every code change goes through a spec ([Sprint 1, p. 3](../../../01_Sprint1_Modernisering.pdf#page=3)).
- **Constraint**: time box: spec 1 is built 10:15-10:50 on 2026-12-10.
- **Assumption**: [OLD/AS-IS.md](../../../OLD/AS-IS.md) is correct for the rules it lists; spot-checked against `Menu.aspx.vb`, `Default.aspx.vb`, `PizzaHelper.vb`, `Contact.aspx` and the `Instelling` table on 2026-12-10.

## Risks

| Risk | Impact | Mitigation |
| ---- | ------ | ---------- |
| The AI "fixes" faults while porting | Spec 1 is no longer a faithful baseline; spec 2 cannot show what changed | List every known fault explicitly as required behaviour; test it |
| Price rounding differs in the new stack (half-to-even, 1 decimal) | Wrong prices on the menu | Tests on all 22 visible menu prices from AS-IS §2.3 |
| Broken-accent data (`piÃ±a`) is "corrected" or crashes the encoding | Not faithful / garbled output | Decide explicitly (round 1) |

## Ideas for design

- Store `PrijsCentExcl` in the data file and port the DLL's price formula, rather than storing final prices, so the rule stays testable.

## Open questions

See round 1 in the Q&A log once answered.

## Q&A log

| Date | Question | Answer |
| ---- | -------- | ------ |
| 2026-12-10 | Q1: Feature name? | `1-modernization`, covering spec 1 only. Feature folders get an index prefix so they sort by creation order (rule added to `CLAUDE.md`). |

## Assets

| File | What it is |
| ---- | ---------- |
| [OLD/AS-IS.md](../../../OLD/AS-IS.md) | Pre-made as-is of the legacy site, with sources per rule (kept in place so its relative source links keep working) |
| [OLD/NachoLogic.md](../../../OLD/NachoLogic.md) | Reverse-engineered description of `NachoLogic.dll` (prices, discounts) |
| [01_Sprint1_Modernisering.pdf](../../../01_Sprint1_Modernisering.pdf) | Sprint 1 briefing, fixed decisions, Definition of done |
| [00_Opdracht.pdf](../../../00_Opdracht.pdf) | Assignment, stakeholders, technical boundaries |
| [OLD/src/](../../../OLD/src/) | Legacy source, DB backup, wayback pages, manual |
