@echo off
setlocal
cd /d "%~dp0"

REM Prefer the project's virtual environment; fall back to Python on PATH.
if exist "%~dp0.venv\Scripts\python.exe" (
    set "PYTHON_EXE=%~dp0.venv\Scripts\python.exe"
) else (
    set "PYTHON_EXE=python"
)

echo ============================================================
echo NEXUS AUTONOMOUS DEVELOPER
echo ============================================================
echo.

"%PYTHON_EXE%" "%~dp0nexus.py"
if errorlevel 1 (
    echo.
    echo NEXUS exited with an error. Read the message above.
    pause
)
endlocal
