@echo off
rem Double-cliquez sur ce fichier pour tout configurer (extension, equipe, cles API, test).
chcp 65001 >nul
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\configurer.ps1"
echo.
pause
