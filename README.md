# Office Management System — Task Management Module (V1)

A modular-monolith internal system for managing engineering and technical tasks, starting with the **Task Management (V1)** module.

## Stack

- **Backend**: FastAPI (Python 3.12), SQLAlchemy 2.0, Alembic, PostgreSQL 16, Argon2 + JWT
- **Frontend**: React, TypeScript, Vite, Material UI (MUI), TanStack Query, `@dnd-kit`, React Hook Form + Zod
- **Infrastructure**: Docker, Docker Compose, Nginx reverse proxy, GitHub Actions CI

## Quick Start (Docker Compose)

1. Copy `.env.example` to `.env`:
   ```bash
   cp .env.example .env
   ```
2. Start the stack:
   ```bash
   docker compose -f infra/docker-compose.yml --env-file .env up --build
   ```
3. Access:
   - App (via Nginx): `http://localhost:8080`
   - API Docs (FastAPI): `http://localhost:8080/docs`
   - Health check: `http://localhost:8080/health`

## Repository Layout

- `backend/` — FastAPI modular monolith (`tasks` active in V1; 8 other modules + `integrations/github` scaffolded as skeletons)
- `frontend/` — Vite + React + TypeScript SPA
- `docs/` — R&D notes, implementation plan, ADRs, and API notes
- `infra/` — Docker Compose, Nginx config, and maintenance scripts
- `.github/workflows/` — Automated CI checks
