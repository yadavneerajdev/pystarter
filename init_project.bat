@echo off
REM Check if project name is provided
if "%~1"=="" (
    echo Usage: %~nx0 ProjectName
    exit /b 1
)

set "PROJECT_NAME=%~1"

echo Creating project directory structure for %PROJECT_NAME%...

REM Create main project directory
mkdir "%PROJECT_NAME%"

REM Change to project directory
cd "%PROJECT_NAME%"

REM Create package directory
mkdir "%PROJECT_NAME%"

REM Create subdirectories inside package
mkdir "%PROJECT_NAME%\utils"
mkdir "%PROJECT_NAME%\core"
mkdir "%PROJECT_NAME%\api"

REM Create tests, scripts, docs directories
mkdir tests
mkdir scripts
mkdir docs

REM Create __init__.py files
copy NUL "%PROJECT_NAME%\__init__.py" >nul
copy NUL "%PROJECT_NAME%\utils\__init__.py" >nul
copy NUL "%PROJECT_NAME%\core\__init__.py" >nul
copy NUL "%PROJECT_NAME%\api\__init__.py" >nul
copy NUL "tests\__init__.py" >nul

REM Create main.py with minimal content
(
echo from %PROJECT_NAME% import main
) > main.py

REM Create starter main.py inside package
(
echo def main():
echo     print("Hello from %PROJECT_NAME%!")
echo
echo if __name__ == "__main__":
echo     main()
) > "%PROJECT_NAME%\main.py"

REM Create config.py with minimal content
(
echo # Configuration settings for %PROJECT_NAME%
) > "%PROJECT_NAME%\config.py"

REM Create README.md
(
echo # %PROJECT_NAME%
echo.
echo This is the %PROJECT_NAME% project.
) > README.md

REM Create Makefile with basic commands
(
echo .PHONY: install test run
echo
echo install:
echo ^\tpoetry install
echo
echo test:
echo ^\tpoetry run pytest tests
echo
echo run:
echo ^\tpoetry run python main.py
) > Makefile

REM Create pyproject.toml with minimal content
(
echo [tool.poetry]
echo name = "%PROJECT_NAME%"
echo version = "0.1.0"
echo description = ""
echo authors = ["Your Name <you@example.com>"]
echo
echo [tool.poetry.dependencies]
echo python = "^3.8"
echo
echo [tool.poetry.dev-dependencies]
echo pytest = "^7.0"
echo pytest-cov = "^4.0"
echo
echo [build-system]
echo requires = ["poetry-core"]
echo build-backend = "poetry.core.masonry.api"
) > pyproject.toml

echo Project structure created successfully.

echo.
echo To install dependencies, run:
echo ^> poetry install
echo.
echo To run the project, use:
echo ^> poetry run python main.py
echo.
echo To run tests, use:
echo ^> poetry run pytest tests

echo.
echo All done! Happy coding!
