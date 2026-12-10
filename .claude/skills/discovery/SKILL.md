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

1. **Locate or create.** Derive a feature name from the argument, `<n>-<kebab-case>` with the next free index (see the root `CLAUDE.md`), and confirm it with the user. When the argument already names an existing `specs/<n>-…` folder, use that one. If `specs/<feature>/Discovery/discovery.md` exists, read it and resume at its `## Open questions` (go to step 3). Otherwise create the folder and the document from [TEMPLATE.md](TEMPLATE.md) with `status: in-progress`.
   _Done when_: the document exists and you know where in it you stand.

2. **Gather facts.** Read what already exists before asking anything: material the user hands you (copy it into `Discovery/` and list it under `## Assets`), the legacy application in `OLD/`, and other features under `specs/`. Dispatch an Explore subagent for wide sweeps. Facts are your job; the user answers only what you cannot look up.
   _Done when_: every question you are about to ask is a decision or knowledge only the user holds.

3. **Interview in rounds.** Use the round format of the `grilling` skill: number each question, give your recommended answer, ask every question whose prerequisites are settled, then wait. Work through every section of the template: business problem, stakeholders and users, current situation, desired outcome, success criteria, key scenarios, scope, constraints and assumptions, risks. Keep probing the **why** behind each answer until it reaches a business reason (money, time, risk, customer, legal).

4. **Write after every round.** Update `discovery.md` straight away: fill the sections the answers settle, append each question and answer to `## Q&A log`, refresh `## Open questions`, bump `updated`. The session may end after any round, and the next one resumes from the document alone.

   Repeat steps 3 and 4 until the completion criterion below holds.

5. **Close the phase.** Write the `## Summary` last. Present it to the user with any deferred questions and ask for approval. On approval, set `status: approved` and tell the user the next step: start a new session and run `/design <feature>`.

## Completion criterion

Every template section is filled, or marked `n/a` with a reason. Every success criterion is measurable. `## Open questions` is empty, or each remaining item is explicitly deferred to design with the user's agreement. The user has approved.
