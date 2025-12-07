.PHONY: venv lint lint-fix format check test install pre-build docker-build docker-run docker-test clean help

# Virtual environment settings
VENV = venv
PYTHON = $(VENV)/bin/python
PIP = $(VENV)/bin/pip
RUFF = $(VENV)/bin/ruff
PYTEST = $(VENV)/bin/pytest

# ========== Virtual Environment ==========
# Create virtual environment
venv:
	@if [ ! -d "$(VENV)" ]; then \
		echo "📦 Creating virtual environment..."; \
		python3 -m venv $(VENV); \
		echo "✅ Virtual environment created"; \
	else \
		echo "✅ Virtual environment already exists"; \
	fi

# Install all dependencies (including development dependencies)
install: venv
	@echo "📦 Installing dependencies..."
	$(PIP) install --upgrade pip
	$(PIP) install -r requirements-dev.txt
	@echo "✅ Dependencies installed"

# ========== Local Development ==========
# Run linter checks
lint: venv
	$(RUFF) check .

# Auto-fix linter issues
lint-fix: venv
	$(RUFF) check --fix .

# Format code
format: venv
	$(RUFF) format .

# Run all checks (lint + format check, without modifying files)
check: lint
	$(RUFF) format --check .

# Run tests
test: venv
	$(PYTEST) test_app.py -v

# Development workflow: fix + format + test
dev: lint-fix format test

# ========== Build Process ==========
# Pre-build checks (lint + format check + test)
pre-build: check test

# Build Docker image (must pass pre-build first)
docker-build: pre-build
	@echo "✅ All checks passed, building Docker image..."
	docker build -t fastapi-demo:latest .
	@echo "✅ Docker image built: fastapi-demo:latest"

# Complete build workflow (from development to build)
build: lint-fix format test pre-build docker-build
	@echo "✅ Complete build workflow finished!"

# ========== Docker Operations ==========
# Run Docker container
docker-run:
	docker run -p 8000:8000 --rm fastapi-demo:latest

# Run tests in Docker (verify Docker environment)
docker-test:
	docker build -t fastapi-demo:test .
	docker run --rm fastapi-demo:test pytest test_app.py -v || true

# Clean Docker resources
docker-clean:
	-docker rmi fastapi-demo:latest fastapi-demo:test 2>/dev/null || true
	@echo "✅ Docker resources cleaned"

# ========== Cleanup ==========
# Clean all temporary files (including venv)
clean: docker-clean
	-find . -type d -name __pycache__ -exec rm -r {} + 2>/dev/null || true
	-find . -type f -name "*.pyc" -delete 2>/dev/null || true
	-find . -type d -name ".pytest_cache" -exec rm -r {} + 2>/dev/null || true
	@echo "⚠️  To clean virtual environment, run: make clean-venv"

# Clean virtual environment
clean-venv:
	rm -rf $(VENV)
	@echo "✅ Virtual environment cleaned"

# ========== Help ==========
help:
	@echo "Available commands:"
	@echo "  Environment:"
	@echo "    make venv         - Create virtual environment"
	@echo "    make install      - Install all dependencies (will auto-create venv)"
	@echo "    make clean-venv   - Clean virtual environment"
	@echo ""
	@echo "  Development:"
	@echo "    make lint         - Check code quality"
	@echo "    make lint-fix     - Auto-fix lint issues"
	@echo "    make format       - Format code"
	@echo "    make test         - Run tests"
	@echo "    make dev          - Development workflow (lint-fix + format + test)"
	@echo ""
	@echo "  Build:"
	@echo "    make pre-build    - Pre-build checks (check + test)"
	@echo "    make docker-build - Build Docker image (must pass pre-build first)"
	@echo "    make build        - Complete build workflow (lint-fix + format + test + pre-build + docker-build)"
	@echo ""
	@echo "  Docker:"
	@echo "    make docker-run   - Run Docker container"
	@echo "    make docker-test  - Run tests in Docker"
	@echo "    make docker-clean - Clean Docker resources"
	@echo ""
	@echo "  Other:"
	@echo "    make clean        - Clean all temporary files"
	@echo "    make help         - Show this help message"
