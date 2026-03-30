# Migration Strategy

Use this guide when a refactor requires more than a local cleanup and must preserve contracts while changing internal structure.

## Core Strategy

Perform migrations in phases. Preserve existing contracts first, then improve internal structure, then retire compatibility only after validation.

## Phase Pattern

### Phase 1: Inventory and containment

- record protected contracts
- identify the exact scope of change
- stop unrelated cleanup from expanding the task
- identify verification points before editing

### Phase 2: Introduce new internal structure

- add service, hook, adapter, or component boundaries
- keep old exports or entry points available
- move logic internally without changing callers first

### Phase 3: Add compatibility layer

Examples:

- old function forwards to new service
- old component wraps new component and translates props
- old route redirects to preserved route behavior
- old payload assembler calls a new mapper internally

### Phase 4: Migrate callers gradually

- update one caller group or module at a time
- validate after each caller migration
- stop if compatibility assumptions break

### Phase 5: Remove compatibility only when proven safe

Remove old paths only after:

- all known call sites migrated
- route and deep-link behavior verified
- tests or smoke checks cover the affected area
- the new path is accepted as the stable contract

## Compatibility Patterns

### 1. Export forwarding

Keep the old export name and redirect internally.

Use when:

- a request helper is being moved to a service layer
- the import path is widely used
- call-site churn would increase risk

### 2. Facade layer

Create a thin facade that preserves the old public contract while reorganizing underlying modules.

Use when:

- multiple internal modules are being restructured
- callers should not learn the new layout immediately

### 3. Adapter layer

Normalize backend or legacy data into a stable internal shape.

Use when:

- DTO instability leaks into multiple UI surfaces
- multiple components repeat null/default conversions

### 4. Wrapper component

Wrap a new component with the old prop shape.

Use when:

- a better internal component API exists
- external component consumers should remain unchanged during migration

## Batch Planning Suggestions

Good batches:

- extract a service without changing page behavior
- extract an adapter for one DTO family
- move one component cluster into feature-local folders
- replace repeated transformation logic in one table and one detail panel

Risky batches:

- changing services, routes, and UI flow at the same time
- renaming API functions while reorganizing folders
- converting multiple features to a new architecture in one pass

## Rollback Mindset

Every migration step should be bounded enough that it can be reverted or isolated quickly.

To preserve rollback clarity:

- avoid unrelated edits in the same batch
- prefer additive changes first
- keep compatibility code obvious and temporary
- summarize exactly what moved and what remained stable

## Validation Sequence

After each phase, confirm:

1. old callers still function
2. new structure is internally coherent
3. request and response paths remain intact
4. user-visible behavior is unchanged
5. no hidden side effects moved incorrectly

## Retirement Rules

When compatibility code becomes unnecessary:

- remove it in a dedicated cleanup step
- verify no imports or runtime references remain
- note the removal explicitly in the summary

## Practical Heuristic

When in doubt, add a thin layer instead of forcing all callers to change at once. Migration friction is usually cheaper than regression fallout.
