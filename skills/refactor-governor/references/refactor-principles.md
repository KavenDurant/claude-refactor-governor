# Refactor Principles

Use this document to anchor refactor decisions before discussing files or code moves.

## Purpose

Refactoring should improve maintainability, legibility, consistency, and change safety without silently changing what the system promises to callers or users.

## Primary Goals

- Improve internal structure while preserving externally consumed contracts.
- Reduce duplication without introducing premature abstractions.
- Make feature boundaries, ownership, and dependencies easier to understand.
- Align implementation with official framework and library guidance where practical.
- Lower future change cost through clearer layering and predictable conventions.

## Core Invariants

Treat these as protected unless the user explicitly authorizes changes:

- endpoint names and intended usage
- request shapes and response consumption paths
- routes and URL semantics
- component interfaces used outside the refactored unit
- persisted storage keys
- event timing and side effects
- visible UI and key user flows

## Refactor vs Rewrite

A refactor changes implementation while preserving behavior.
A rewrite replaces behavior, architecture, or contracts with a new design.

If the proposed work requires changing system promises rather than internal organization, classify it as a rewrite or migration task and state that clearly.

## Safe Improvement Areas

These are usually safe refactor targets:

- extracting services, hooks, and adapters
- moving transformation logic out of views
- clarifying file and symbol names
- isolating repeated UI patterns
- consolidating duplicated business rules
- introducing feature-local structure
- improving testability and observability

## Unsafe Improvement Areas

These require explicit analysis and often user approval:

- changing API names or endpoint contracts
- changing route paths or route parameter semantics
- changing persisted key names or storage behavior
- changing default filters, sort order, or auto-refresh timing
- changing form field naming or payload assembly
- changing permission checks or feature-flag logic
- changing data-fetch timing in a way users can observe

## Good Refactor Characteristics

A good refactor should be:

- incremental
- verifiable
- reversible in bounded steps
- locally understandable
- consistent with project conventions
- explainable in terms of preserved contracts and reduced complexity

## Bad Refactor Characteristics

A bad refactor often:

- expands scope while editing
- renames externally used contracts casually
- combines cleanup, feature changes, and architecture changes in one batch
- invents abstractions without repeatable need
- spreads backend inconsistency handling across multiple UI layers
- removes legacy paths before confirming migration completeness

## Refactor Decision Test

Before making a structural change, check:

1. What contract does this code currently expose?
2. Who depends on that contract?
3. Can internal structure improve without changing that contract?
4. If not, can a compatibility layer preserve the old contract temporarily?
5. How will the change be verified immediately after implementation?

## Recommended Sequence

1. Inventory contracts.
2. Identify structural problems.
3. Search for project-local patterns to reuse.
4. Check official documentation for alignment.
5. Choose the smallest useful migration step.
6. Add compatibility layers where needed.
7. Validate and summarize preserved behavior.

## Outcome Standard

The final state should be easier to maintain than the starting state, but not more clever than necessary. Prefer clarity and continuity over novelty.
