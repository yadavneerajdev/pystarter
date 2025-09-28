# Engine 🚀

A professional Python project starter generated with `init_project.sh`.

This project comes preconfigured with:

- [Poetry](https://python-poetry.org/) for dependency management
- Makefile for common tasks (install, run, test, lint, format)
- Pre-configured linters (Black, Flake8, Isort)
- CI workflow (GitHub Actions)
- Example source code, tests, docs, and scripts

---

## 📦 Setup

### 1. Generate the project

- **Unix/macOS:**  
  Run the provided script:
  ```bash
  ./init_project.sh
  ```
- **Windows:**  
  Double-click or run:
  ```
  init_project.bat
  ```

### 2. Install dependencies

- **All platforms:**
  ```bash
  poetry install
  ```

### 3. Common tasks

- **Unix/macOS (using Makefile):**

  ```bash
  make run      # Run the app
  make test     # Run tests
  make format   # Format code
  make lint     # Lint code
  ```

- **Windows (using Poetry commands in terminal):**
  ```
  poetry run python -m engine    # Run the app
  poetry run pytest              # Run tests
  poetry run black src tests     # Format code
  poetry run flake8 src tests    # Lint code
  ```

---

## 📂 Project Structure

```
engine/
├── src/engine/       # Main source code
├── tests/            # Unit tests
├── docs/             # Documentation
├── scripts/          # Helper scripts
├── pyproject.toml    # Poetry config
├── Makefile          # Commands for dev workflow
└── .github/          # CI configuration
```

---

That’s it — a clean, professional structure to get started right away.
