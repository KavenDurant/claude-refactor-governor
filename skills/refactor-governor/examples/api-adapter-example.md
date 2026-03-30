# API Adapter Example

This example shows how to preserve a legacy API helper while moving implementation toward a service and adapter architecture.

## Problem

A codebase has this helper used across many screens:

```ts
export const getVirtualDiskList = (params: DiskListParams) => {
  return get<DiskListResponse>("/virtual-disk/list", params);
};
```

Problems:

- raw DTO fields leak directly into UI
- multiple screens format the same fields differently
- future service composition is difficult

## Goal

Move to:

- `diskService.ts` for request ownership
- `diskAdapter.ts` for DTO normalization
- stable legacy export during migration

## New internal structure

```text
src/features/disk/
├── api/
│   └── diskService.ts
├── adapters/
│   └── diskAdapter.ts
└── types/
    ├── disk.dto.ts
    └── disk.model.ts
```

## Compatibility-first pattern

### New service

```ts
export const diskService = {
  getList: (params: DiskListParams) => {
    return get<DiskListResponse>("/virtual-disk/list", params);
  },
};
```

### New adapter

```ts
export const toDiskRow = (dto: DiskDto): DiskRow => ({
  id: dto.id,
  name: dto.disk_name,
  sizeGb: dto.size_gb,
  status: dto.status,
});
```

### Legacy export preserved

```ts
export const getVirtualDiskList = (params: DiskListParams) => {
  return diskService.getList(params);
};
```

## Call-site migration pattern

### Before

```ts
const response = await getVirtualDiskList(params);
setRows(response.data.list);
```

### Transitional migration

```ts
const response = await getVirtualDiskList(params);
setRows(response.data.list.map(toDiskRow));
```

### Final internal migration

Once callers are grouped by feature, they may use the service directly:

```ts
const response = await diskService.getList(params);
setRows(response.data.list.map(toDiskRow));
```

## Why this is safer than a direct rewrite

- old import paths remain usable
- endpoint path and payload shape are unchanged
- UI moves toward stable view models gradually
- DTO instability is isolated in one place

## When to remove the legacy export

Remove only after confirming:

- all callers migrated
- no re-export barrels depend on it
- no dynamic import or code generation path still references it

This pattern reduces regression risk while still improving structure.
