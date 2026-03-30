# Claude Refactor Governor

A Claude Code plugin repository centered on a governance-style refactoring skill.

`refactor-governor` helps Claude refactor existing projects without turning the task into an uncontrolled rewrite. The skill emphasizes API preservation, behavior equivalence, official scaffold alignment, and standardized project structure.

## What this plugin includes

- `skills/refactor-governor/SKILL.md` — the main reusable skill
- reference documents for contract protection, standardization, migration, and official alignment
- worked examples showing compatibility-first refactor patterns
- an optional checklist helper script for repeatable validation

## What problem it solves

Many refactor prompts are too vague. Claude may over-abstract, change external contracts, or reorganize code in ways that break the project’s conventions. This plugin provides a stricter workflow so refactoring stays controlled and reviewable.

Use this plugin when the goal is to:

- preserve existing APIs while improving internal structure
- standardize a project gradually instead of rewriting it
- align implementation with official framework or library guidance
- introduce service, adapter, hook, and feature boundaries safely
- govern multi-step refactor work with explicit validation and summaries

## Included skill

### `refactor-governor`

This skill should trigger for prompts such as:

- “重构项目，但不要影响现有功能”
- “在不改接口的前提下重构”
- “按官方脚手架整理项目”
- “做标准化治理式重构”
- “保留 API 做结构优化”
- “refactor this codebase without breaking existing behavior”
- “align this project with official best practices without changing contracts”

The skill enforces:

- external contract inventory before editing
- compatibility-first migration patterns
- batch-by-batch validation
- summary of preserved contracts and remaining debt

## Repository structure

```text
claude-refactor-governor/
├── .claude-plugin/
│   └── plugin.json
├── LICENSE
├── README.md
├── scripts/
│   └── verify-refactor-checklist.sh
└── skills/
    └── refactor-governor/
        ├── SKILL.md
        ├── examples/
        │   ├── api-adapter-example.md
        │   ├── folder-restructure-example.md
        │   └── react-feature-refactor-example.md
        └── references/
            ├── api-preservation-checklist.md
            ├── migration-strategy.md
            ├── refactor-principles.md
            ├── scaffold-alignment.md
            └── standardization-rules.md
```

## Installation

### Option 1: Local plugin directory

Use Claude Code with the repository as a plugin directory:

```bash
claude --plugin-dir /path/to/claude-refactor-governor
```

### Option 2: Clone into the local plugins workspace

```bash
git clone https://github.com/KavenDurant/claude-refactor-governor.git
claude --plugin-dir /path/to/claude-refactor-governor
```

## Recommended usage prompts

Try prompts like:

- `重构这个模块，但不能改任何现有 API`
- `按 React 官方最佳实践整理这个页面结构，保持行为一致`
- `把这个功能重构成 feature 分层，先保留旧导出做兼容`
- `治理式重构这个项目，先盘点契约再改造`
- `标准化这个目录，但不要改路由、接口和表单字段`

## How the skill behaves

The skill does not treat refactoring as a free-form cleanup task. It requires:

1. inventorying contracts first
2. discovering current project patterns first
3. checking official framework guidance before introducing structure
4. planning the migration in phases
5. preferring adapters, facades, compatibility exports, and view-model mapping
6. validating every batch before expanding scope
7. ending with a preservation and debt summary

## Scope and limitations

This plugin is designed for **governed refactoring**, not unconstrained rewriting.

It is intentionally conservative about:

- changing endpoint names or request shapes
- changing routes or URL parameters
- changing persisted storage keys
- changing component props used externally
- changing user-visible behavior without explicit approval

If a better architecture would require breaking those contracts, the skill is expected to surface the trade-off and ask for a decision rather than silently imposing a rewrite.

## Design principles

- Prefer behavior equivalence over architectural purity
- Prefer official guidance over invented structure
- Prefer incremental migration over big-bang rewrites
- Prefer compatibility layers over forced call-site rewrites
- Prefer explicit acceptance criteria over vague “cleanup” goals

## Development notes

The repository structure and skill authoring style follow the patterns demonstrated by the official `plugin-dev` plugin for Claude Code, especially around:

- third-person trigger descriptions
- imperative skill instructions
- progressive disclosure via `references/` and `examples/`

## Validate plugin structure

Run the included checklist helper from the repository root:

```bash
./scripts/verify-refactor-checklist.sh .
```

Or run it against an absolute repository path:

```bash
/path/to/claude-refactor-governor/scripts/verify-refactor-checklist.sh \
  /path/to/claude-refactor-governor
```

## License

MIT
