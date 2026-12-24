@echo off
powershell -NoProfile -ExecutionPolicy Bypass -Command "$p=[IO.Path]::Combine([Environment]::GetFolderPath('Startup'),'NEXUS.lnk'); if(Test-Path $p){Remove-Item -LiteralPath $p -Force; 'NEXUS auto-start removed.'} else {'NEXUS startup shortcut not found.'}"
pause
