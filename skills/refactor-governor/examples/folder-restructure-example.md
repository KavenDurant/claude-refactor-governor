# Folder Restructure Example

This example shows how to move a flat module into a feature-oriented layout without turning the reorganization into a breaking change.

## Flat starting point

```text
src/
├── api/user.ts
├── components/UserForm.tsx
├── components/UserTable.tsx
├── hooks/useUserDialog.ts
├── pages/UserManagement.tsx
├── types/user.ts
└── utils/user.ts
```

Problems:

- ownership is unclear
- user-specific files are spread across global folders
- future user feature work requires hopping between unrelated directories

## Target feature layout

```text
src/features/user/
├── api/
│   └── userService.ts
├── components/
│   ├── UserForm.tsx
│   └── UserTable.tsx
├── hooks/
│   └── useUserDialog.ts
├── pages/
│   └── UserManagement.tsx
├── types/
│   └── user.ts
└── utils/
    └── user.ts
```

## Safe migration sequence

### Batch 1: Move files without changing public contracts

- keep existing exports
- keep route file path or route import compatibility where needed
- update internal imports only as required

### Batch 2: Add compatibility re-exports if necessary

If other code imports `src/api/user.ts`, keep a forwarding file temporarily:

```ts
export * from "../features/user/api/userService";
```

If components are imported from old shared paths, keep narrow compatibility files only for actively used imports.

### Batch 3: Validate behavior

Confirm:

- route still renders
- page still fetches data
- forms still submit same payload
- modals and dialogs still open the same way
- import graph remains valid

### Batch 4: Remove compatibility only after proof

Delete forwarding files only when all imports have migrated and smoke checks pass.

## Why this matters

Folder cleanup often becomes risky when it is mixed with behavior changes. A governed restructure preserves entry points and reduces confusion in stages.

## Rule of thumb

If the benefit is mainly ownership clarity, prefer additive moves and compatibility re-exports before any broader standardization work.
