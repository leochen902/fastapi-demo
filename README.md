# FastAPI Docker Demo

A simple FastAPI application containerized with Docker, featuring automated code quality checks, testing, and build workflows.

## Features

- 🚀 FastAPI web application
- 🐳 Docker containerization
- ✅ Automated testing with pytest
- 🔍 Code linting and formatting with Ruff
- 🔄 Complete build workflow with Makefile
- 📦 Virtual environment isolation

## Requirements

- Python 3.14+
- Docker (for containerization)
- Make (for using Makefile commands)

## Quick Start

### 1. Clone the Repository

```bash
git clone git@github.com:leochen902/fastapi-demo.git
cd fastapi-demo
```

### 2. Install Dependencies

```bash
make install
```

This will:
- Create a virtual environment automatically
- Install all dependencies (including development tools)

### 3. Run the Application Locally

```bash
# Activate virtual environment (if not using Makefile)
source venv/bin/activate

# Run the application
uvicorn app:app --reload
```

The application will be available at `http://localhost:8000`

### 4. Test the API

```bash
curl http://localhost:8000/
```

Expected response:
```json
{"message":"Hello from FastAPI in Docker!"}
```

## Development Workflow

### Code Quality Checks

```bash
# Check code quality
make lint

# Auto-fix lint issues
make lint-fix

# Format code
make format

# Run all checks (lint + format check)
make check
```

### Testing

```bash
# Run tests
make test

# Complete development workflow (lint-fix + format + test)
make dev
```

## Docker Workflow

### Build Docker Image

```bash
# Complete build workflow (includes all checks and tests)
make build

# Or step by step:
make pre-build    # Run pre-build checks
make docker-build  # Build Docker image
```

### Run Docker Container

```bash
# Run the container
make docker-run

# Or manually:
docker run -p 8000:8000 --rm fastapi-demo:latest
```

### Test in Docker

```bash
# Run tests inside Docker container
make docker-test
```

## Available Make Commands

### Environment

- `make venv` - Create virtual environment
- `make install` - Install all dependencies (auto-creates venv)
- `make clean-venv` - Clean virtual environment

### Development

- `make lint` - Check code quality
- `make lint-fix` - Auto-fix lint issues
- `make format` - Format code
- `make test` - Run tests
- `make dev` - Development workflow (lint-fix + format + test)

### Build

- `make pre-build` - Pre-build checks (check + test)
- `make docker-build` - Build Docker image (must pass pre-build first)
- `make build` - Complete build workflow

### Docker

- `make docker-run` - Run Docker container
- `make docker-test` - Run tests in Docker
- `make docker-clean` - Clean Docker resources

### Other

- `make clean` - Clean all temporary files
- `make help` - Show help message

## Project Structure

```
docker-python-demo/
├── app.py                 # FastAPI application
├── test_app.py            # Test cases
├── Dockerfile             # Docker build configuration
├── .dockerignore          # Files to exclude from Docker build
├── Makefile               # Build and development commands
├── pyproject.toml         # Ruff linter configuration
├── requirements.txt       # Production dependencies
├── requirements-dev.txt   # Development dependencies
├── .gitignore            # Git ignore rules
└── README.md             # This file
```

## API Endpoints

### GET /

Returns a welcome message.

**Response:**
```json
{
  "message": "Hello from FastAPI in Docker!"
}
```

## Testing

The project includes comprehensive unit tests:

```bash
# Run all tests
make test

# Run tests with verbose output
pytest test_app.py -v
```

Test coverage includes:
- Root route functionality
- Response data types
- Message content validation
- 404 error handling

## Code Quality

This project uses:
- **Ruff** for linting and code formatting
- **pytest** for testing
- **Pre-commit checks** before Docker builds

All code must pass linting and formatting checks before building Docker images.

## Docker Image Details

- **Base Image:** `python:3.14-slim`
- **Port:** 8000
- **Working Directory:** `/app`
- **Production Dependencies Only:** The Docker image only includes production dependencies to keep the image size small
