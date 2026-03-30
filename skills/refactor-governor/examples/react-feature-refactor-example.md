# React Feature Refactor Example

This example shows how to refactor a flat React feature into a clearer feature-oriented structure without changing routes, request contracts, or user-visible behavior.

## Starting point

```text
src/pages/HostManagement/
├── HostPage.tsx
├── HostTable.tsx
├── HostDetail.tsx
├── hostApi.ts
├── utils.ts
└── types.ts
```

Common problems:

- `HostPage.tsx` fetches data, maps DTOs, opens modals, and owns too much state.
- `HostTable.tsx` repeats field formatting logic already used elsewhere.
- `hostApi.ts` returns raw backend DTOs that leak into every component.
- route behavior is stable, but internal structure is hard to extend.

## Target structure

```text
src/features/host/
├── api/
│   └── hostService.ts
├── adapters/
│   └── hostAdapter.ts
├── components/
│   ├── HostTable.tsx
│   └── HostDetail.tsx
├── hooks/
│   └── useHostPage.ts
├── pages/
│   └── HostPage.tsx
└── types/
    ├── host.dto.ts
    └── host.model.ts
```

## Preserved contracts

- route path remains unchanged
- page-level props remain unchanged
- request helper signature remains available during migration
- table columns render the same visible values
- detail panel still opens from the same interaction path

## Migration steps

### Step 1: Preserve the old API entry

Keep the old export available while moving logic into a service:

```ts
// old path kept temporarily
export const getHostList = (params: HostListParams) => {
  return hostService.getHostList(params);
};
```

### Step 2: Introduce DTO and view model separation

```ts
export interface HostDto {
  id: string;
  host_name: string;
  cpu_total: number;
  mem_total_mb: number;
}

export interface HostRow {
  id: string;
  name: string;
  cpuTotal: number;
  memoryTotalMb: number;
}
```

```ts
export const toHostRow = (dto: HostDto): HostRow => ({
  id: dto.id,
  name: dto.host_name,
  cpuTotal: dto.cpu_total,
  memoryTotalMb: dto.mem_total_mb,
});
```

### Step 3: Move orchestration into a hook

`useHostPage.ts` should own:

- fetch and reload logic
- table selection state
- modal open or close state
- action handlers

`HostPage.tsx` should mostly compose:

- toolbar
- table
- detail panel
- modal group

### Step 4: Keep rendering components narrow

`HostTable.tsx` should accept view-model-ready rows rather than raw DTOs.

Benefits:

- formatting logic becomes consistent
- table does not need to know backend naming
- multiple views can consume the same mapped shape

## Outcome

The feature is easier to reason about, but no external caller had to learn a new route, request shape, or interaction path.

## Why this is a governed refactor

- old API export preserved
- route preserved
- behavior preserved
- internal structure improved in phases
- mapping centralized instead of duplicated
