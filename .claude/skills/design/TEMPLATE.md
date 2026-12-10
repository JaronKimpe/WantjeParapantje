---
feature: <feature-name>
phase: design
status: in-progress
updated: YYYY-MM-DD
---

# <Feature title>: Design

Discovery: [discovery.md](../Discovery/discovery.md)

## Summary

<Written last. One paragraph: the approach in plain words, the key decisions, and the shape of the implementation.>

## Current architecture

<What exists today that the feature touches.>

```mermaid
flowchart LR
    %% current components and how they connect
```

## Solution overview

```mermaid
flowchart LR
    %% target components: new ones and changed ones
```

<What the reader should take from the diagram: which components are new, which change, and why.>

## Decisions

| # | Decision | Status | Outcome |
| - | -------- | ------ | ------- |
| D1 |         | open   |         |

### D1: <title>

- **Context**: <the force that makes this a decision, with a link to the discovery section it comes from>
- **Options**: <option A: trade-offs> / <option B: trade-offs>
- **Decision**: <the chosen option>
- **Consequences**: <what follows, good and bad>

## Data model

```mermaid
erDiagram
    %% entities and relations the feature adds or changes
```

## Key flows

### <Key scenario from discovery>

```mermaid
sequenceDiagram
    %% actor, UI, services, data
```

## UI prototypes

| Prototype | Question it answers | Verdict |
| --------- | ------------------- | ------- |
| [<screen>.html](prototypes/<screen>.html) |  |  |

## Implementation plan

1. **<Slice>**: <what it delivers end to end, and how it is verified>

## Testing approach

<What gets tested at which level, and which scenarios cover the success criteria.>

## Traceability

| Discovery item | Delivered by |
| -------------- | ------------ |
| Success criterion 1 | D1, slice 2 |

## Open questions

- [ ] <question> (owner)
