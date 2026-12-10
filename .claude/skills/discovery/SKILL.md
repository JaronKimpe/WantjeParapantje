---
name: discovery
description: Phase 1 of the feature workflow. Q&A with the user on the what and why of a feature, captured in specs/<feature>/Discovery/discovery.md.
argument-hint: "<feature-name or short idea>"
disable-model-invocation: true
---

# Discovery

Discovery pins down **what** the feature is and **why** it matters: the business problem, who has it, and what success looks like. The **how** belongs to `/design`; when the user drifts into solutions, park the idea under `## Ideas for design` and steer back to the problem.

The workflow rules (folder layout, frontmatter, resuming) live in the root `CLAUDE.md`.

## Steps

1. **Locate or create.** Derive a feature name from the argument, `<n>-<kebab-case>` with the next free index (see the root `CLAUDE.md`), and confirm it with the user. When the argument already names an existing `specs/<n>-…` folder, use that one. If `specs/<feature>/Discovery/discovery.md` exists, read it, add any [TEMPLATE.md](TEMPLATE.md) sections it lacks, finish step 2 for whatever is still missing, and resume at its `## Open questions`. Otherwise create the folder and the document from [TEMPLATE.md](TEMPLATE.md) with `status: in-progress`.
   _Done when_: the document exists and you know where in it you stand.

2. **Gather facts.** Read what already exists before asking anything: material the user hands you (copy it into `Discovery/` and list it under `## Assets`), the legacy application in `OLD/`, and other features under `specs/`. Dispatch an Explore subagent for wide sweeps. Facts are your job; the user answers only what you cannot look up.
   - **Brief**: the written assignment or request for this feature, wherever it lives (repo root, `Discovery/`, the user's message). Read it in full and give every requirement, fixed decision and exclusion its own row in `## Requirements from the brief`, with its source. What the brief decides is settled: write it into the document as decided.
   - **Existing behaviour**: when the feature replaces or changes something that exists, trace every in-scope page, link and input through the source code and data, including empty, unknown and special-character values. Record each fault and crash in `## Existing faults and crashes`, with its source and, where the brief settles it, what the new version does. Existing analyses are leads: confirm each rule you rely on in the source.

   _Done when_: every statement in the brief has a row, every in-scope page, link and input has been traced, the findings are written to the document, and every question you are about to ask is a decision or knowledge only the user holds.

3. **Interview in rounds.** Use the round format of the `grilling` skill: number each question, give your recommended answer, ask every question whose prerequisites are settled, then wait. Write the round's questions and recommended answers to `## Open questions` before you ask them. Work through every section of the template: business problem, stakeholders and users, current situation, undecided faults and crashes, desired outcome, success criteria, key scenarios, scope, constraints and assumptions, risks. Keep probing the **why** behind each answer until it reaches a business reason (money, time, risk, customer, legal).

4. **Write after every round.** Update `discovery.md` straight away: fill the sections the answers settle, move each answered question from `## Open questions` to `## Q&A log` with its answer, bump `updated`. The session may end after any round, and the next one resumes from the document alone.

   Repeat steps 3 and 4 until the completion criterion below holds.

5. **Check against the brief.** Reread the brief itself, add any requirement that has no row yet, and fill `Covered in` with the section that covers each one, checking that the section agrees with the brief. An uncovered or contradicted requirement is a gap: fix it from the brief, or go back to step 3 when it needs the user.
   _Done when_: every row names a section that agrees with the brief.

6. **Close the phase.** Write the `## Summary` last. Present it to the user with any deferred questions and ask for approval. On approval, set `status: approved` and tell the user the next step: start a new session and run `/design <feature>`.

## Completion criterion

Every template section is filled, or marked `n/a` with a reason. Every requirement from the brief is covered. Every fault and crash has a source and a decided outcome. Every success criterion is measurable. `## Open questions` is empty, or each remaining item is explicitly deferred to design with the user's agreement. The user has approved.
