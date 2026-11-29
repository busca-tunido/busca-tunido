# Context & Architectural Guidelines for AI Coding Assistants (BuscaTuNido Monorepo)

This document establishes high-level monorepo conventions, shared development constraints, and root commands for **BuscaTuNido**.

---

## 1. Monorepo Structure & Submodules

The workspace manages two Git submodules alongside a shared task runner:

```text
busca-tunido/
├── .gitmodules        # Git submodule configuration
├── web/               # Next.js frontend (submodule)
├── api/               # NestJS + Prisma (PostgreSQL + MongoDB) backend (submodule)
├── justfile           # Root task runner (just)
├── README.md          # Project overview
└── AGENTS.md          # Monorepo agent rules and guidelines
```

For multi-step or parallel work, use the chat agent harness directly (native subagents and configured MCP servers) working straight in `api/` and `web/`. Do **not** create `tasks/*.md` files or external orchestration scripts.

---

## 2. Root Commands (`justfile`)

- `just install`: Initialize submodules, install dependencies in `web` and `api`, and generate both Prisma clients.
- `just prisma-generate`: Generate both MongoDB (`schema.prisma`) and PostgreSQL (`schema.sql.prisma`) Prisma clients.
- `just db-push`: Push the PostgreSQL Prisma schema (`schema.sql.prisma`) to Neon.
- `just check [target]`, `just typecheck [target]`, `just test [target]`: Run Biome, TypeScript, and Vitest across `web`, `api`, or `both`.
- `just review [target]`: Run Biome without modifying files.
- `just verify [target]`: Run `review`, `typecheck`, and `test` sequentially across `web`, `api`, or `both`.
- `just openapi`: Generate Prisma clients, build `api`, export OpenAPI schema, and regenerate `web` client types.
- `just postman`: Regenerate `api/buscatunido.postman_collection.json`.
- `just seed`: Seed both PostgreSQL and MongoDB via `api`.
- `just dev-web` / `just dev-api`: Start local development servers.

---

## 3. General Development Constraints

1. **No Code Comments**: Do not write comments inside code unless explicitly requested by the user. Use descriptive naming and explicit types instead.
2. **No Direct Config Edits**: Never modify `package.json` or `pnpm-lock.yaml` manually to add dependencies. Use `pnpm add <pkg>`.
3. **Strict Typing**: Standard typing notations are mandatory in TypeScript. `interface` and `any` are forbidden (`type` aliases only).
4. **Conventional Commits**: Commit messages must be concise, single-line only (e.g., `feat(auth): add student domain validation`).
5. **Feature Branching & Integration to Main**: Every significant change, feature, or non-trivial bug fix must be developed within a dedicated branch (e.g., `feat/<name>`, `fix/<name>`), thoroughly tested, and merged cleanly into `main` upon completion.
6. **Brand Name**: Always format as `BuscaTuNido` (PascalCase, single word).
7. **Strict Prohibition of Hardcoded Values & Seed-First Rule**: Hardcoded values, dummy/mock data, synthetic fallbacks, or arbitrary magic numbers/strings are strictly prohibited across both `api` and `web` unless explicitly requested by the user. Initial, sample, or test data must live in `api/scripts/seeds/` or dedicated test fixtures. Always connect to real APIs, database sources, or display clean empty states.
8. **Ephemeral Verification & Incremental Caches**: Never run persistent background daemons (`--watch`) in agent verification routines. All verification checks must be one-shot and terminate cleanly. Preserve `.tsbuildinfo` incremental caches.
9. **100% OpenAPI Parity & Backend-First Contract Rule**: The backend API must maintain 100% OpenAPI documentation completeness across all endpoints and DTOs. The frontend must exclusively consume types generated from OpenAPI via `just openapi`; manual reimplementation of backend types and synthetic fallbacks are strictly prohibited. Any new field or capability must first be implemented in the backend before being consumed in the frontend.
