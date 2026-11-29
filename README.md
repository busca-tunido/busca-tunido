# BuscaTuNido

Monorepository for the BuscaTuNido student accommodation platform.

## Architecture

```text
busca-tunido/
├── web/   # Frontend Next.js application (Git submodule)
└── api/   # Backend NestJS REST API with PostgreSQL + MongoDB (Git submodule)
```

## Public Deployments & Links

- **Official Web App**: [https://buscatunido.vercel.app](https://buscatunido.vercel.app)
- **API deployment**: Cloud Run. Configure the assigned service URL in the web application's `API_INTERNAL_URL`. OpenAPI documentation is available at `/api/docs` on that host.

## Submodules

- **Web Repository**: [https://github.com/busca-tunido/web.git](https://github.com/busca-tunido/web.git)
- **API Repository**: [https://github.com/busca-tunido/api.git](https://github.com/busca-tunido/api.git)

## Getting Started

### Prerequisites

- **Node.js** 24.x
- **pnpm** 12.21.0
- **just**: Command runner
- **PostgreSQL** (Neon) & **MongoDB Atlas**

### Clone with Submodules

```bash
git clone --recurse-submodules https://github.com/busca-tunido/busca-tunido.git
# If already cloned without submodules:
git submodule update --init --recursive
```

### Quick Commands

All common tasks can be run directly from the root using [just](https://github.com/casey/just):

```bash
# Install dependencies across all submodules
just install

# Quality gate, typecheck, and tests
just check                # Run Biome check/autofix across web and api
just typecheck            # Run TypeScript check across web and api
just test                 # Run Vitest test suites across web and api
just review               # Check both submodules without writing files
just verify               # Run review, typecheck, and test across web and api

# OpenAPI contract, Postman & Databases
just prisma-generate      # Generate MongoDB and PostgreSQL Prisma clients
just db-push              # Push PostgreSQL schema to Neon
just openapi              # Build api, export OpenAPI schema, and regenerate web types
just postman              # Regenerate Postman collection from OpenAPI
just seed                 # Seed PostgreSQL and MongoDB databases via api

# Development servers
just dev-web              # Start Next.js frontend (Turbopack)
just dev-api              # Start NestJS backend in watch mode
```
