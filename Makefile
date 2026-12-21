.PHONY: up down logs build backend-dev frontend-dev test-backend test-frontend lint

up:
	docker compose -f infra/docker-compose.yml --env-file .env up -d --build

down:
	docker compose -f infra/docker-compose.yml down

logs:
	docker compose -f infra/docker-compose.yml logs -f

build:
	docker compose -f infra/docker-compose.yml --env-file .env build

backend-dev:
	cd backend && .venv/Scripts/python -m uvicorn app.main:app --reload --port 8000

frontend-dev:
	cd frontend && npm run dev

test-backend:
	cd backend && .venv/Scripts/python -m pytest

test-frontend:
	cd frontend && npm test

lint:
	cd backend && .venv/Scripts/python -m ruff check app tests
	cd frontend && npm run typecheck
