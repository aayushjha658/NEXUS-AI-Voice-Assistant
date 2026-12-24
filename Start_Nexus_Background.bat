@echo off
setlocal
cd /d "%~dp0"
if exist "%~dp0.venv\Scripts\pythonw.exe" (
    start "" "%~dp0.venv\Scripts\pythonw.exe" "%~dp0nexus.py" --background
) else (
    where pythonw >nul 2>nul
    if errorlevel 1 (
        echo pythonw.exe nahi mila. Pehle Python virtual environment setup karein.
        pause
    ) else (
        for /f "delims=" %%P in ('where pythonw') do (
            start "" "%%P" "%~dp0nexus.py" --background
            goto :done
        )
    )
)
:done
endlocal
