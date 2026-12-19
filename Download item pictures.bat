@echo off
rem Redownloads all item pictures from tarkov.dev now (about 35 MB, a few minutes). Normally not needed:
rem the app's launchers keep the pictures up to date by themselves.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0download-pictures.ps1" -Full
echo.
pause
