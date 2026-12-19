@echo off
rem Opens the app, then puts Edge in "efficiency mode": below-normal CPU priority,
rem so whenever the game and Edge both want the CPU, Windows serves the game first.
rem It only changes Edge (msedge) and never touches the game. It lasts until Edge fully closes.
start "" msedge --app="file:///%~dp0index.html?eff=1"
start "" /min powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep 5; Get-Process msedge -ErrorAction SilentlyContinue | ForEach-Object { try { $_.PriorityClass = 'BelowNormal' } catch {} }"
rem Keeps the item picture pack up to date in the background (first run: downloads it; then checks weekly for new items).
start "" /min /low powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0download-pictures.ps1" -Auto
