@echo off
rem Opens the app WITHOUT efficiency mode (Edge keeps its normal CPU priority).
start "" msedge --app="file:///%~dp0index.html"
rem Keeps the item picture pack up to date in the background (first run: downloads it; then checks weekly for new items).
start "" /min /low powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0download-pictures.ps1" -Auto
