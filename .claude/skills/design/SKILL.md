---
name: design
description: Phase 2 of the feature workflow. Decides and documents the technical approach for a discovered feature, with Mermaid diagrams and HTML UI prototypes, in specs/<feature>/Design/.
argument-hint: "<feature-name>"
disable-model-invocation: true
---

# Design

Design turns an approved discovery into **how** the feature gets built: the technical decisions, the shape of the implementation, and, when there is UI, clickable prototypes. A reader should understand the design from its diagrams first and its prose second.

The workflow rules (folder layout, frontmatter, resuming, diagram conventions) live in the root `CLAUDE.md`.

## Steps

1. **Check and locate.** Read `specs/<feature>/Discovery/discovery.md`. When its status is not `approved`, stop and offer to resume `/discovery` instead. If `specs/<feature>/Design/design.md` exists, read it and resume at its `## Open questions` and undecided decisions. Otherwise create it from [TEMPLATE.md](TEMPLATE.md) with `status: in-progress`.
   _Done when_: discovery is approved and you know where in the design you stand.

2. **Map the terrain.** Dispatch an Explore subagent over the parts of the codebase (and `OLD/`) the feature touches: current architecture, data model, integrations, conventions. Record what matters under `## Current architecture`, with a diagram.
   _Done when_: every component the feature touches is named in that section.

3. **List the decisions.** Derive every technical decision the feature needs from discovery's scope, key scenarios, constraints and `## Ideas for design`. Add each to the `## Decisions` table as `open`.

4. **Decide in rounds.** Use the round format of the `grilling` skill: per decision, the options, their trade-offs against discovery's constraints and success criteria, and your recommendation. After every round, write each settled decision as a decision record (context, options, decision, consequences), mark it `decided` in the table, refresh `## Open questions` and bump `updated`. Decisions often reveal new ones: add those to the table as you go.

5. **Prototype the UI.** When the feature has a user interface, build prototypes in `Design/prototypes/`, one file per screen or flow (`<screen>.html`):
   - **Self-contained**: plain HTML with inline CSS and JS, no build step, opens by double-click.
   - **Realistic**: domain sample data and real labels.
   - **Comparable**: when the user is choosing between layouts, put the variants in one file behind a switcher.

   Link each prototype from `## UI prototypes` with the question it answers, show it to the user, and record their verdict there. Skip this step, with a one-line note in the section, when there is no UI.

6. **Describe the implementation.** Fill `## Solution overview`, `## Data model`, `## Key flows`, `## Implementation plan` and `## Testing approach`. Every key scenario from discovery gets a sequence diagram or a flowchart. The implementation plan is an ordered list of vertical slices, each one shippable and testable on its own.

7. **Trace back.** Fill `## Traceability`: every success criterion and key scenario from discovery maps to the design elements that deliver it. A row without a design element is a gap: go back to step 3.

8. **Close the phase.** Write the `## Summary` last. Present it to the user with any deferred questions and ask for approval. On approval, set `status: approved` and tell the user the design is ready for implementation.

## Completion criterion

Every decision in the table is `decided`. Every discovery success criterion and key scenario has a traceability row. Every section has its diagram or is marked `n/a` with a reason. UI prototypes exist and have a recorded verdict when the feature has UI. `## Open questions` is empty. The user has approved.
