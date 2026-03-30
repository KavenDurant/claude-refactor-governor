# Standardization Rules

Use these rules to improve consistency without over-engineering the codebase.

## 1. Layering Rules

Separate responsibilities clearly:

- pages compose feature pieces and page-level orchestration
- components render UI and handle local interaction
- hooks own reusable stateful behavior and orchestration logic
- services or API modules perform requests and persistence interactions
- adapters map backend DTOs to internal or view-friendly models
- types define stable contracts close to the owning feature or module

Avoid collapsing all of these into a page file.

## 2. Naming Rules

Prefer names that reveal role and ownership.

Examples:

- `hostService.ts` for network-facing feature services
- `useHostTable.ts` for hook-based table orchestration
- `hostAdapter.ts` for DTO-to-view mapping
- `HostTable.tsx` for presentational or composed table component
- `types.ts` or `host.types.ts` for local contracts

Avoid vague names such as:

- `helper.ts`
- `common.ts`
- `data.ts`
- `temp.ts`
- `manager.ts` when the role is not clear

## 3. Extraction Rules

Extract logic when one of these is true:

- the same transformation appears twice or is clearly reusable
- the same side-effect sequence appears in multiple places
- the page mixes orchestration with network and mapping logic
- component JSX becomes difficult to scan because business logic is embedded inline
- a feature uses multiple view states that deserve a dedicated hook

Do not extract solely to reduce line count.

## 4. Feature Boundary Rules

Keep business-specific logic inside the feature until reuse is real.

Move to shared locations only when:

- two or more features use the same logic or component in genuinely similar ways
- the abstraction is stable enough to deserve cross-feature ownership
- the API of the shared unit is simpler than the duplicated local code it replaces

## 5. Adapter Rules

Use adapters when:

- backend field names are awkward or inconsistent
- multiple views transform the same DTO repeatedly
- null-handling or fallback shaping is duplicated
- a view model differs meaningfully from the raw API response

Keep adapters deterministic and side-effect free.

## 6. Service Rules

Use services or request modules to:

- centralize endpoint usage
- preserve or expose stable call signatures
- isolate transport concerns from UI code
- coordinate multiple low-level requests when needed

Do not let pages construct raw payloads in multiple places if a service can standardize that logic.

## 7. Component Rules

Prefer:

- small focused components
- composition over inheritance
- explicit props over hidden global coupling
- wrapper components for compatibility when migrating APIs

Avoid:

- components that both fetch data and deeply manage unrelated layout concerns unless that is the established page-container pattern
- shared components that encode feature-specific business rules

## 8. Hook Rules

Use hooks for:

- stateful orchestration
- reusable fetch + transform + action flows
- repeated modal or drawer state logic
- memoized derived state with clear ownership

Avoid hooks that merely rename local state without increasing clarity.

## 9. Cleanup Rules

Delete dead code only after confirming:

- no remaining imports or runtime references
- compatibility wrappers are no longer needed
- replacement paths are already validated

When uncertain, keep the compatibility layer and mark it for later removal.

## 10. Review Rules

At the end of a standardization refactor, confirm:

- names communicate role
- responsibilities are split coherently
- duplicated mapping or orchestration was reduced
- feature ownership is clearer
- external contracts still behave the same

Standardization should make the codebase easier to extend, not just more visually organized.
