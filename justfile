set windows-shell := ["powershell.exe", "-NoProfile", "-Command"]

default:
    @just --list

install:
    git submodule update --init --recursive
    pnpm -C web install
    pnpm -C api install
    just prisma-generate

prisma-generate:
    pnpm -C api run prisma:generate

db-push:
    pnpm -C api exec prisma db push --schema=prisma/schema.sql.prisma

typecheck target="both":
    @if ("{{target}}" -in @("both", "api")) { pnpm -C api exec tsc --noEmit -p tsconfig.build.json }
    @if ("{{target}}" -in @("both", "web")) { pnpm -C web exec tsc --noEmit }

check target="both":
    @if ("{{target}}" -in @("both", "api")) { pnpm -C api run check }
    @if ("{{target}}" -in @("both", "web")) { pnpm -C web run check }

review target="both":
    @if ("{{target}}" -in @("both", "api")) { pnpm -C api run review }
    @if ("{{target}}" -in @("both", "web")) { pnpm -C web run review }

test target="both":
    @if ("{{target}}" -in @("both", "api")) { pnpm -C api run test }
    @if ("{{target}}" -in @("both", "web")) { pnpm -C web run test }

verify target="both":
    just review {{target}}
    just typecheck {{target}}
    just test {{target}}

openapi:
    pnpm -C api run build
    pnpm -C api run openapi:export
    pnpm -C web run api:generate
    pnpm -C web exec biome format --write src/lib/api-schema.d.ts src/lib/openapi.json

postman:
    pnpm -C api run generate:postman

dev-web:
    pnpm -C web dev

dev-api:
    pnpm -C api start:dev

seed:
    pnpm -C api run db:seed
