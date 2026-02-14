# CI/CD Setup Guide

## GitHub Actions Configuration

Due to GitHub permissions, the CI/CD workflow file needs to be created manually with appropriate permissions.

Create `.github/workflows/ci.yml` with the following content after enabling workflows permission in your repository:

```yaml
name: CI/CD Pipeline

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main, develop ]

jobs:
  backend-test:
    name: Backend Tests
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgres:14
        env:
          POSTGRES_USER: test_user
          POSTGRES_PASSWORD: test_password
          POSTGRES_DB: test_db
        options: >-
          --health-cmd pg_isready
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
        ports:
          - 5432:5432
    steps:
      - uses: actions/checkout@v3
      - name: Set up Python
        uses: actions/setup-python@v4
        with:
          python-version: '3.10'
      - name: Install dependencies
        working-directory: ./backend
        run: |
          python -m pip install --upgrade pip
          pip install -r requirements.txt
      - name: Run tests
        working-directory: ./backend
        env:
          DATABASE_URL: postgresql+asyncpg://test_user:test_password@localhost:5432/test_db
          SECRET_KEY: test-secret-key-min-32-characters-long
          JWT_SECRET_KEY: test-jwt-secret-key-min-32-characters
        run: |
          pytest tests/ -v --cov=app

  frontend-test:
    name: Frontend Tests
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Set up Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
      - name: Install dependencies
        working-directory: ./frontend
        run: npm ci
      - name: Run linter
        working-directory: ./frontend
        run: npm run lint
      - name: Build
        working-directory: ./frontend
        run: npm run build
```

## Alternative CI/CD Platforms

### GitLab CI
Create `.gitlab-ci.yml`:
```yaml
stages:
  - test
  - build

backend-test:
  stage: test
  image: python:3.10
  services:
    - postgres:14
  script:
    - cd backend
    - pip install -r requirements.txt
    - pytest tests/ -v

frontend-test:
  stage: test
  image: node:18
  script:
    - cd frontend
    - npm ci
    - npm run build
```

### Jenkins
See `deployment/jenkins/` directory for Jenkinsfile (to be created)

### Manual Testing
Run tests locally:
```bash
# Backend
cd backend
pytest tests/ -v

# Frontend
cd frontend
npm run test
```
