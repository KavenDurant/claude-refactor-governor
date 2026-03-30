---
name: Refactor Governor
description: This skill should be used when the user asks to preserve APIs while refactoring, reorganize a project without changing behavior, align an existing codebase with official framework or scaffold practices, or standardize project structure through governance-style refactoring. Example triggers include "在不改接口的前提下重构", "重构但不能影响现有功能", "按官方脚手架整理项目", and "refactor this project without breaking existing behavior". It enforces API preservation, behavior equivalence, scaffold alignment, and standardized architecture during refactoring.
version: 0.1.0
---

# Refactor Governor

Use this skill to perform controlled refactoring on an existing project without turning the task into an uncontrolled rewrite. Focus on preserving external contracts, keeping runtime behavior stable, and moving the codebase toward a clearer and more official structure.

## Overview

Refactoring is not the same as rewriting. Treat a refactor request as a governance task first and a code-change task second.

Protect what the rest of the system depends on:

- API exports and endpoint usage
- request parameter shapes and response consumption paths
- routes, URL parameters, and navigation entry points
- component props used across modules
- storage keys and permission points
- load timing, refresh timing, side effects, and visible behavior

Improve what is internal and safe to standardize:

- folder structure
- service and adapter layers
- component boundaries
- hook extraction
- naming consistency
- duplicated transformation logic
- feature-local organization

## Non-Negotiable Rules

- Inventory protected contracts before changing code.
- Treat API shape, routes, props, storage keys, and visible behavior as contracts unless explicitly told otherwise.
- Prefer adapters, facades, compatibility exports, and mapping layers over direct contract replacement.
- Refactor in small batches. Do not perform a repo-wide rewrite in one pass.
- Validate each batch before increasing scope.
- Check current project conventions before introducing a new pattern.
- Align with official documentation or official scaffold patterns before inventing structure.
- Report trade-offs explicitly when an architectural improvement would break a contract.

## Required Workflow

### 1. Inventory contracts first

List the parts of the feature or module that other code depends on.

Document at least:

- exported API functions
- endpoint paths and HTTP methods
- request params and payload shapes
- response fields consumed by UI or state logic
- routes and route params
- component props used externally
- form field names and submit payloads
- localStorage or sessionStorage keys
- permission checks and feature gates
- loading, polling, lazy-loading, and refresh timing
- side effects triggered after save, delete, submit, or navigation

Consult `references/api-preservation-checklist.md`.

### 2. Discover current patterns before proposing structure

Search the repository for similar implementations before introducing new abstractions.

Inspect:

- existing feature folders
- current request/service patterns
- shared component conventions
- naming patterns for hooks, adapters, and types
- route organization
- current test or verification conventions

Reuse working patterns when they are already coherent. Standardization should reduce divergence, not introduce a second architecture.

### 3. Verify official alignment before restructuring

Before introducing a new layout or pattern, check the relevant official guidance:

- framework structure guidance
- router structure guidance
- state management guidance
- UI library usage guidance
- build tool or framework scaffold conventions

Do not copy “community style” over explicit official guidance unless the project already depends on that pattern and consistency outweighs migration cost.

Consult `references/scaffold-alignment.md`.

### 4. Produce a refactor plan before editing

State the following clearly:

- current problems
- intended outcome
- protected contracts
- allowed internal changes
- migration steps
- compatibility strategy
- risk points
- validation plan
- rollback or containment points

If the scope is large, split the work into batches such as:

1. inventory and rename only
2. service extraction
3. adapter extraction
4. component or hook extraction
5. call-site migration
6. dead-code cleanup after validation

### 5. Refactor with compatibility first

Prefer these patterns when improving structure:

- keep old exported API names and route entry points while redirecting implementation internally
- add service layers without forcing immediate call-site rewrites
- add DTO-to-ViewModel adapters for unstable backend fields
- wrap legacy components and translate old props into new internal props
- move data shaping out of pages and into adapters or hooks
- move repeated side-effect logic into dedicated hooks or services

Avoid direct replacement when a compatibility layer can preserve safety.

Consult `references/migration-strategy.md`.

### 6. Validate after each batch

Run the narrowest useful verification after each change batch.

Verify at the appropriate level:

- type checks
- lint
- build
- targeted tests
- route smoke checks
- key user flows
- API request shape confirmation
- rendering behavior confirmation

Do not keep expanding the refactor after a failed validation.

### 7. Summarize the result explicitly

End the task with a structured summary:

- protected contracts preserved
- internal structure improvements made
- compatibility shims added
- remaining technical debt
- intentional temporary decisions
- backend alignment gaps, if any

## Preferred Structural Outcomes

Aim for clearer boundaries, not maximum abstraction.

Examples of good outcomes:

- page components compose feature pieces instead of owning every concern
- API calls live in service or request modules, not deeply inside view code
- DTO normalization happens once in adapters, not repeatedly in tables and forms
- reusable UI patterns move into shared components only when reused or clearly reusable
- feature-specific logic stays local to the feature instead of leaking into global utilities too early

Consult `references/standardization-rules.md`.

## Refactor Levels

### Level 1: Conservative

Use for stable or risky areas.

Allowed actions:

- rename for clarity
- extract small helpers or hooks
- isolate repeated JSX or transformation code
- move types next to the feature
- preserve all exports and entry points unchanged

### Level 2: Standardization

Use for targeted structure improvement without changing external contracts.

Allowed actions:

- introduce feature folders
- split page, components, hooks, services, adapters, and types
- preserve legacy exports through compatibility wrappers
- standardize naming and layering
- reduce duplication across a bounded feature area

### Level 3: Architecture upgrade

Use only with explicit approval and staged verification.

Allowed actions:

- reorganize major folders
- migrate to a new project-wide structure
- replace obsolete internal patterns
- stage compatibility layers and gradually retire them

Do not execute this level as a single-pass rewrite.

## Decision Heuristics

When choosing between a cleaner structure and safer compatibility:

- prefer compatibility if the affected contract is externally consumed
- prefer migration in phases if more than one subsystem is affected
- prefer project consistency if official guidance allows multiple valid structures
- prefer official guidance if the current structure is ad hoc and fragmented
- prefer local feature improvements before global platform changes

## Anti-Patterns

Avoid these common refactor failures:

- changing behavior and calling it “just a refactor”
- renaming exports, routes, or storage keys without protection
- merging multiple concerns into a new abstraction prematurely
- introducing a new architecture that conflicts with current project conventions
- deleting old paths before verifying all callers have migrated
- moving backend inconsistency handling into every UI component
- doing a large restructure without an inventory of contracts and verification points

## Output Format

When responding during a governed refactor, include these sections when useful:

1. Contract inventory
2. Current issues
3. Target structure
4. Migration steps
5. Validation performed
6. Preserved contracts
7. Remaining debt

## Additional Resources

### Reference Files

Consult these files for detailed guidance:

- `references/refactor-principles.md` — goals, invariants, and boundaries for safe refactoring
- `references/api-preservation-checklist.md` — contract inventory and API preservation checklist
- `references/scaffold-alignment.md` — aligning structure with official framework and library patterns
- `references/standardization-rules.md` — naming, layering, extraction, and feature-boundary rules
- `references/migration-strategy.md` — phased migration and compatibility-first rollout patterns

### Example Files

Use these examples to model the desired style of change:

- `examples/react-feature-refactor-example.md` — page-to-feature refactor with services, hooks, and adapters
- `examples/api-adapter-example.md` — preserve legacy API exports while moving to a service layer
- `examples/folder-restructure-example.md` — incremental migration from flat folders to feature-oriented structure

### Optional Utility

- `scripts/verify-refactor-checklist.sh` — lightweight checklist helper for manual validation and review

## Final Reminder

Perform refactoring as controlled modernization. Preserve what the system promises, improve what the implementation can safely evolve, and make each migration step explainable, reviewable, and reversible.
