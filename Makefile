# MSWD Laguna - Makefile for common tasks

.PHONY: help install dev build test clean deploy

help:
	@echo "MSWD Laguna - Available Commands"
	@echo "=================================="
	@echo "make install    - Install all dependencies"
	@echo "make dev        - Start development environment"
	@echo "make build      - Build production images"
	@echo "make test       - Run all tests"
	@echo "make lint       - Run linters"
	@echo "make clean      - Clean build artifacts"
	@echo "make migrate    - Run database migrations"
	@echo "make seed       - Seed initial data"
	@echo "make backup     - Backup database"
	@echo "make logs       - View application logs"

install:
	@echo "Installing backend dependencies..."
	cd backend && pip install -r requirements.txt
	@echo "Installing frontend dependencies..."
	cd frontend && npm install
	@echo "Installing chatbot dependencies..."
	cd ai-chatbot && pip install -r requirements.txt

dev:
	@echo "Starting development environment..."
	docker-compose up -d

dev-logs:
	docker-compose logs -f

stop:
	@echo "Stopping development environment..."
	docker-compose down

build:
	@echo "Building production images..."
	docker-compose -f docker-compose.prod.yml build

test:
	@echo "Running backend tests..."
	cd backend && pytest tests/ -v --cov=app
	@echo "Running frontend tests..."
	cd frontend && npm run test

test-backend:
	cd backend && pytest tests/ -v --cov=app --cov-report=html

test-frontend:
	cd frontend && npm run test

lint:
	@echo "Linting backend..."
	cd backend && black . && flake8 app/
	@echo "Linting frontend..."
	cd frontend && npm run lint

format:
	cd backend && black .
	cd frontend && npm run format

migrate:
	@echo "Running database migrations..."
	docker-compose exec backend alembic upgrade head

migrate-create:
	@echo "Creating new migration..."
	docker-compose exec backend alembic revision --autogenerate -m "$(name)"

seed:
	@echo "Seeding database..."
	docker-compose exec backend python scripts/seed_data.py

create-admin:
	@echo "Creating admin user..."
	docker-compose exec backend python scripts/create_admin.py

backup:
	@echo "Backing up database..."
	docker-compose exec postgres pg_dump -U mswd_user mswd_laguna > backup_$(shell date +%Y%m%d_%H%M%S).sql

restore:
	@echo "Restoring database from $(file)..."
	docker-compose exec -T postgres psql -U mswd_user mswd_laguna < $(file)

logs:
	docker-compose logs -f

logs-backend:
	docker-compose logs -f backend

logs-frontend:
	docker-compose logs -f frontend

logs-chatbot:
	docker-compose logs -f chatbot

shell-backend:
	docker-compose exec backend bash

shell-db:
	docker-compose exec postgres psql -U mswd_user mswd_laguna

clean:
	@echo "Cleaning build artifacts..."
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	find . -type d -name "*.egg-info" -exec rm -rf {} +
	cd frontend && rm -rf dist/ node_modules/.vite
	cd backend && rm -rf .pytest_cache/ htmlcov/ .coverage

clean-all: clean
	docker-compose down -v
	cd frontend && rm -rf node_modules/
	cd backend && rm -rf venv/
	cd ai-chatbot && rm -rf venv/

deploy:
	@echo "Deploying to production..."
	git pull origin main
	docker-compose -f docker-compose.prod.yml down
	docker-compose -f docker-compose.prod.yml build
	docker-compose -f docker-compose.prod.yml up -d
	docker-compose -f docker-compose.prod.yml exec backend alembic upgrade head

health:
	@echo "Checking service health..."
	@curl -s http://localhost:8000/health || echo "Backend: DOWN"
	@curl -s http://localhost:8001/health || echo "Chatbot: DOWN"
	@curl -s http://localhost:3000 || echo "Frontend: DOWN"

status:
	docker-compose ps
