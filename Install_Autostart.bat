@echo off
setlocal
cd /d "%~dp0"
if not exist "%~dp0.venv\Scripts\pythonw.exe" (
  echo Pehle setup complete karein: .venv create karein aur requirements install karein.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -Command "$W=New-Object -ComObject WScript.Shell; $S=$W.CreateShortcut([Environment]::GetFolderPath('Startup') + '\\NEXUS.lnk'); $S.TargetPath='%~dp0.venv\Scripts\pythonw.exe'; $S.Arguments='"%~dp0nexus.py" --background'; $S.WorkingDirectory='%~dp0'; $S.Description='NEXUS background voice assistant'; $S.Save()"
if errorlevel 1 (
  echo Startup shortcut create nahi hua.
) else (
  echo NEXUS ab Windows login par background mein start hoga.
)
pause
endlocal
