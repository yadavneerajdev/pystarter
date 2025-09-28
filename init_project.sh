#!/bin/bash

# Usage: ./init_project.sh my_project
PROJECT_NAME=$1

if [ -z "$PROJECT_NAME" ]; then
  echo "❌ Please provide a project name"
  echo "👉 Example: ./init_project.sh my_project"
  exit 1
fi

echo "🚀 Creating Python project structure: $PROJECT_NAME"

# Root project directory
mkdir -p $PROJECT_NAME/{src/$PROJECT_NAME/{utils,core,api},tests,docs,scripts,.github/workflows}

# --- Root Files ---
cat > $PROJECT_NAME/README.md <<EOL
# $PROJECT_NAME

A professional Python project starter.

## 🚀 Setup

### Install dependencies
\`\`\`bash
poetry install
\`\`\`

### Run the app
\`\`\`bash
poetry run $PROJECT_NAME
\`\`\`

### Run tests
\`\`\`bash
poetry run pytest
\`\`\`
EOL

cat > $PROJECT_NAME/LICENSE <<EOL
MIT License
Copyright (c) $(date +%Y) Your Name
EOL

cat > $PROJECT_NAME/.gitignore <<EOL
__pycache__/
*.pyc
*.pyo
*.egg-info/
.venv/
.env
.cache/
.mypy_cache/
.coverage
dist/
build/
EOL

cat > $PROJECT_NAME/Makefile <<EOL
.PHONY: install lint test format run

install:
	poetry install

lint:
	poetry run flake8 src tests

format:
	poetry run black src tests
	poetry run isort src tests

test:
	poetry run pytest -v --cov=src --cov-report=term-missing

run:
	poetry run $PROJECT_NAME
EOL

cat > $PROJECT_NAME/pyproject.toml <<EOL
[tool.poetry]
name = "$PROJECT_NAME"
version = "0.1.0"
description = "A professional Python project starter"
authors = ["Your Name <you@example.com>"]
readme = "README.md"
packages = [{ include = "$PROJECT_NAME", from = "src" }]

[tool.poetry.dependencies]
python = "^3.10"

[tool.poetry.group.dev.dependencies]
pytest = "^7.0"
pytest-cov = "^4.0"
black = "^24.0"
isort = "^5.12"
flake8 = "^6.0"
coverage = "^7.0"

[build-system]
requires = ["poetry-core"]
build-backend = "poetry.core.masonry.api"

[tool.black]
line-length = 88

[tool.isort]
profile = "black"

[tool.pytest.ini_options]
testpaths = ["tests"]

[tool.poetry.scripts]
$PROJECT_NAME = "$PROJECT_NAME.main:main"
EOL

cat > $PROJECT_NAME/.pre-commit-config.yaml <<EOL
repos:
  - repo: https://github.com/psf/black
    rev: 24.4.2
    hooks:
      - id: black
  - repo: https://github.com/PyCQA/isort
    rev: 5.12.0
    hooks:
      - id: isort
  - repo: https://github.com/PyCQA/flake8
    rev: 6.1.0
    hooks:
      - id: flake8
EOL

cat > $PROJECT_NAME/.flake8 <<EOL
[flake8]
max-line-length = 88
extend-ignore = E203, W503
exclude = .git,__pycache__,build,dist,.venv
EOL

cat > $PROJECT_NAME/.pylintrc <<EOL
[MASTER]
ignore=tests

[MESSAGES CONTROL]
disable=C0114,C0115,C0116
EOL

cat > $PROJECT_NAME/.editorconfig <<EOL
root = true

[*]
charset = utf-8
indent_style = space
indent_size = 4
end_of_line = lf
insert_final_newline = true
trim_trailing_whitespace = true
EOL

cat > $PROJECT_NAME/.github/workflows/ci.yml <<EOL
name: CI

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Set up Python
        uses: actions/setup-python@v4
        with:
          python-version: "3.10"
      - name: Install Poetry
        run: pip install poetry
      - name: Install dependencies
        run: poetry install
      - name: Lint
        run: make lint
      - name: Test
        run: make test
EOL

# --- Source Files ---
cat > $PROJECT_NAME/src/$PROJECT_NAME/__init__.py <<EOL
"""$PROJECT_NAME package initializer."""
EOL

cat > $PROJECT_NAME/src/$PROJECT_NAME/config.py <<EOL
import os

class Config:
    APP_NAME = "$PROJECT_NAME"
    DEBUG = os.getenv("DEBUG", "False").lower() == "true"
EOL

cat > $PROJECT_NAME/src/$PROJECT_NAME/main.py <<EOL
from .config import Config

def main():
    print(f"Hello from {Config.APP_NAME}! Debug={Config.DEBUG}")

if __name__ == "__main__":
    main()
EOL

cat > $PROJECT_NAME/src/$PROJECT_NAME/utils/__init__.py <<EOL
"""Utility functions package."""
EOL

cat > $PROJECT_NAME/src/$PROJECT_NAME/utils/file_utils.py <<EOL
def read_file(path: str) -> str:
    with open(path, "r", encoding="utf-8") as f:
        return f.read()

def write_file(path: str, content: str) -> None:
    with open(path, "w", encoding="utf-8") as f:
        f.write(content)
EOL

cat > $PROJECT_NAME/src/$PROJECT_NAME/core/__init__.py <<EOL
"""Core business logic package."""
EOL

cat > $PROJECT_NAME/src/$PROJECT_NAME/core/service.py <<EOL
def add(a: int, b: int) -> int:
    return a + b
EOL

cat > $PROJECT_NAME/src/$PROJECT_NAME/api/__init__.py <<EOL
"""API package."""
EOL

cat > $PROJECT_NAME/src/$PROJECT_NAME/api/routes.py <<EOL
def get_status() -> dict:
    return {"status": "ok"}
EOL

# --- Tests ---
cat > $PROJECT_NAME/tests/__init__.py <<EOL
\"\"\"Tests package.\"\"\"
EOL

cat > $PROJECT_NAME/tests/test_main.py <<EOL
from src.$PROJECT_NAME.core.service import add
from src.$PROJECT_NAME.api.routes import get_status

def test_add():
    assert add(2, 3) == 5

def test_get_status():
    assert get_status()["status"] == "ok"
EOL

cat > $PROJECT_NAME/tests/conftest.py <<EOL
# Shared pytest fixtures can go here
EOL

# --- Docs ---
cat > $PROJECT_NAME/docs/index.md <<EOL
# Documentation for $PROJECT_NAME
EOL

cat > $PROJECT_NAME/docs/usage.md <<EOL
# Usage

Example usage of $PROJECT_NAME.
EOL

# --- Scripts ---
cat > $PROJECT_NAME/scripts/run_local.sh <<EOL
#!/bin/bash
poetry run $PROJECT_NAME
EOL
chmod +x $PROJECT_NAME/scripts/run_local.sh

cat > $PROJECT_NAME/scripts/db_migrate.py <<EOL
def migrate():
    print("Running DB migrations...")

if __name__ == "__main__":
    migrate()
EOL

echo "✅ Project $PROJECT_NAME created successfully with Poetry and starter files!"
cd $PROJECT_NAME || exit
echo "📦 Installing dependencies with Poetry..."
poetry install
echo "🎉 Setup complete! Now you can run:"
echo "   cd $PROJECT_NAME"
echo "   make run"