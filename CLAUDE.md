# Way of working

Every feature moves through a phased, document-driven workflow. Each phase is a skill, writes everything it produces to `specs/<feature-name>/<Phase>/`, and ends in a **phase document** that a fresh Claude session can resume from without the conversation that produced it.

| # | Phase     | Skill                  | Phase document                         | Answers                                                         |
| - | --------- | ---------------------- | -------------------------------------- | --------------------------------------------------------------- |
| 1 | Discovery | `/discovery <feature>` | `specs/<feature>/Discovery/discovery.md` | **What and why**: business problem, users, outcomes, scope     |
| 2 | Design    | `/design <feature>`    | `specs/<feature>/Design/design.md`       | **How**: technical decisions, implementation approach, UI prototypes |

```mermaid
flowchart LR
    idea([Feature idea]) --> D1["/discovery<br/>Q&A: what & why"]
    D1 --> A1{{"discovery.md<br/>status: approved"}}
    A1 --> D2["/design<br/>decisions, diagrams, prototypes"]
    D2 --> A2{{"design.md<br/>status: approved"}}
    A2 --> next([Implementation])
```

## Folder layout

```
specs/
  <n>-<feature-name>/        index + kebab-case, e.g. 1-modernization, 2-online-ordering
    Discovery/
      discovery.md           the phase document
      <assets>               everything else the phase used or made: source docs, screenshots, notes
    Design/
      design.md              the phase document
      prototypes/*.html      UI prototypes, one self-contained file per screen or flow
      <assets>
```

**Feature names** start with an index so `specs/` sorts in order of creation: take the highest index already in `specs/` and add one (the first feature is `1-…`). The index is part of the name everywhere: folder, `feature:` frontmatter, and the `/discovery` and `/design` arguments. It never changes after creation, even when features are dropped.

`specs/` holds this workflow. `openspec/` is the separate OpenSpec tooling described in `README.md`.

## Phase documents: the handoff contract

The phase document is the **single source of truth** for its phase; the conversation is disposable. A decision that only lives in chat is lost when the session ends, so the skill writes to the document after every round of Q&A, not at the end.

Every phase document starts with this frontmatter:

```yaml
---
feature: <feature-name>
phase: discovery | design
status: in-progress | approved
updated: YYYY-MM-DD
---
```

- `status: approved` is set only on the user's explicit approval.
- A phase starts only when the previous phase is `approved`. Otherwise, say which phase is unfinished and offer to resume it.
- `## Open questions` is always current: it is where a resumed session picks up.
- Later phases link to earlier documents by relative path instead of copying their content. When a later phase proves an earlier document wrong, fix the earlier document (with the user's agreement) and bump its `updated`.

## Resuming in a new session

When the user names a feature or asks to continue: read the phase documents under `specs/<feature>/` in phase order. The current phase is the first one missing or not `approved`. Report the feature, current phase, status and open questions in a few lines, then continue with that phase's skill.

## Diagrams

Diagrams are Mermaid, inline in the Markdown, so they render on GitHub and in VS Code.

- Pick the type by question: `flowchart` for processes and components, `sequenceDiagram` for interactions over time, `erDiagram` for data, `stateDiagram-v2` for lifecycles.
- Keep a diagram under ~15 nodes; split it when it grows past that.
- Follow every diagram with one to three sentences saying what the reader should take from it.
- Quote labels that contain punctuation (`A["Order (draft)"]`) and avoid the bare node id `end`: both break the Mermaid parser.
