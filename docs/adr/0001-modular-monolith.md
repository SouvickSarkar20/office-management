# ADR 0001: Modular Monolith Architecture

## Status
Accepted

## Context
The Office Management System spans 9 domain modules (`tasks`, `employees`, `attendance`, `projects`, `customers`, `partners`, `communication`, `work_orders`, `reporting`) plus external integrations (`github`). Building microservices up front adds unnecessary deployment and cross-service transaction overhead for an internal team.

## Decision
Use a **single deployable FastAPI backend** organized into isolated domain modules under `backend/app/modules/<module>/` and matching feature directories under `frontend/src/features/<feature>/`. Each module owns its models, schemas, repository, service, and router, communicating through explicit service interfaces.

## Consequences
- Simple local development and single-database ACID transactions.
- Clear boundaries allow extracting any module into a separate service later if needed.
