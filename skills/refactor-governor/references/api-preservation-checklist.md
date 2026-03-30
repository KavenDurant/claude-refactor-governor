# API Preservation Checklist

Use this checklist before and during any governed refactor.

## 1. Exported API Surface

Identify and record:

- exported functions and class methods
- exported constants and enums used externally
- re-export barrels and alias exports
- default exports relied on by import paths
- naming expected by other modules

Questions:

- Which exports are imported outside the current folder?
- Which exports are part of stable feature usage rather than purely local code?
- Can the old export remain while implementation moves internally?

## 2. Endpoint and Request Contracts

Confirm:

- endpoint paths
- HTTP methods
- query parameter names
- path parameter names
- request body structure
- default values and omitted-field behavior
- pagination, sorting, and filtering semantics

Questions:

- Does the current UI rely on a specific request timing or payload shape?
- Do multiple views reuse the same request helper with shared expectations?
- Can a new service function preserve the old call signature?

## 3. Response Consumption Contracts

Identify:

- fields read by tables, forms, cards, and badges
- nested response access paths
- empty-state assumptions
- null or missing-field handling
- data transformation repeated across views

Questions:

- Which response fields are already effectively part of a stable contract?
- Can backend DTO instability be isolated through an adapter or mapper?
- Will a transformed view model preserve visible behavior?

## 4. Route Contracts

Record:

- route paths
- route params
- search params
- menu entry points
- breadcrumb assumptions
- redirect behavior
- deep-link expectations

Questions:

- Are users or other modules linking directly to this route?
- Will moving files change route semantics or only internal organization?
- Is any route state or search param behavior user-visible?

## 5. Component Interface Contracts

Inspect:

- props accepted by shared or exported components
- callback signatures
- controlled vs uncontrolled behavior
- render prop usage
- ref forwarding expectations

Questions:

- Is the component used outside the immediate feature?
- Can a wrapper preserve the old props while a new component API evolves internally?
- Are default prop values part of visible behavior?

## 6. Form Contracts

Check:

- field names
- validation timing
- submit payload shape
- initial value mapping
- reset behavior
- field visibility conditions

Questions:

- Does the backend expect exact payload naming?
- Do parent components depend on submit timing or callback shape?
- Can payload normalization move to a single mapper?

## 7. Storage and Session Contracts

Track:

- localStorage keys
- sessionStorage keys
- cookie names
- serialization format
- migration expectations

Questions:

- Does any other page or bootstrap logic read the same key?
- Can a migration helper preserve compatibility if the internal schema changes?

## 8. Side-Effect Contracts

Identify:

- refresh after create/update/delete
- polling cadence
- lazy-load activation
- cache invalidation timing
- toast or notification behavior
- navigation after save or delete

Questions:

- Is this behavior expected by users or by downstream code?
- Can the implementation move without changing the visible sequence?

## 9. Compatibility Patterns

Prefer one of these when contracts cannot be changed immediately:

- legacy export forwarding to a new service
- wrapper component translating old props to new props
- adapter mapping old payloads to new internal shapes
- facade function preserving old call sites
- route shim or redirect preserving deep links

## 10. Validation Before Declaring Success

Confirm:

- old imports still resolve where intended
- request payloads remain compatible
- key response fields still render as expected
- routes and deep links still work
- form submit behavior still matches expectations
- storage keys and side effects still behave consistently

## Red Flags

Stop and reassess if any of these appear:

- deleting old exports before proving all consumers migrated
- changing payload names “for consistency” without explicit approval
- moving data transformations into multiple UI call sites
- mixing API changes with structural refactor in one batch
- changing route shape while also reorganizing folders

Use this checklist as a gate, not a retrospective note.
