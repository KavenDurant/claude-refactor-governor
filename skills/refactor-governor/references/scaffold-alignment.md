# Scaffold Alignment

Use this guide when the user asks for “official” structure, “standardized” organization, or alignment with framework best practices.

## Alignment Principles

- Prefer official documentation over ad hoc community patterns.
- Prefer project consistency when official guidance allows multiple valid structures.
- Prefer gradual migration when the project is already in production.
- Prefer clear separation of responsibilities over perfect folder symmetry.

## What “Official Alignment” Should Mean

Official alignment should not mean blindly copying a starter template into an existing codebase.

Treat official alignment as:

- following official routing patterns where route semantics matter
- using official composition patterns for components and hooks
- using UI library APIs in the supported, current way
- organizing state, services, and components in ways that match documented expectations
- avoiding obsolete or deprecated APIs where possible

## Recommended Evaluation Order

1. Read current project structure.
2. Identify dominant local conventions.
3. Check official documentation for the affected technology.
4. Decide whether the project should:
   - keep current structure and standardize locally, or
   - move gradually toward a clearer official-style structure
5. Avoid introducing a structure that competes with the rest of the repo.

## Common Alignment Targets

### React-style organization

Aim for:

- components focused on rendering and composition
- hooks handling reusable stateful behavior
- services or API modules handling network and persistence concerns
- adapters or mappers normalizing backend shapes before UI consumption
- feature-local files grouped together when they change together

Avoid:

- pages owning every concern
- view components assembling raw DTOs repeatedly
- business rules spread across tables, forms, and cards separately

### Router alignment

Aim for:

- route definitions in predictable locations
- route path semantics preserved during internal moves
- route params and search params handled consistently
- route-level data logic separated from presentational components when appropriate

Avoid:

- file moves that silently change deep-link behavior
- mixing route redesign with simple folder cleanup unless explicitly requested

### State management alignment

Aim for:

- keeping local state local when possible
- lifting or centralizing state only when multiple consumers need it
- separating server state concerns from view-state concerns
- using store modules or hooks consistently with the chosen library’s intended style

Avoid:

- introducing global state to solve purely local complexity
- keeping derived state in multiple layers simultaneously

### UI library alignment

Aim for:

- supported, documented component APIs
- current prop names and current composition patterns
- consistent spacing, layout, and interaction rules

Avoid:

- reviving deprecated props for convenience
- embedding business logic directly into presentational wrappers if the library already expects composition around them

## Structure Patterns to Prefer

### Feature-oriented structure

Useful when a domain has enough complexity to deserve local ownership.

```text
src/
  features/
    host/
      api/
      components/
      hooks/
      adapters/
      types/
      pages/
```

Benefits:

- domain changes stay local
- dependencies are easier to trace
- migration can happen feature by feature

### Shared + feature-local split

Useful for mature applications with both shared UI and domain-specific modules.

```text
src/
  components/
  hooks/
  services/
  utils/
  features/
```

Benefits:

- reusable primitives remain global
- feature complexity remains bounded
- standardization can happen incrementally

## When Not to Force Alignment

Do not force a scaffold-style structure when:

- the project already has a clear and stable house style
- the target framework does not mandate a single structure
- the migration cost is much larger than the maintainability gain
- preserving external integration behavior is more important than visual folder symmetry

## Official Alignment Checklist

Before declaring success, confirm:

- the new structure matches official mental models, not just file names
- the project is more consistent than before
- no deprecated library usage was introduced
- route, API, and state boundaries are clearer
- the new structure can be extended by the next feature without a second reorganization

## Practical Rule

Use official guidance to remove ambiguity, not to justify unnecessary movement. The best aligned refactor is the one that makes the codebase more predictable without making the migration itself the main risk.
