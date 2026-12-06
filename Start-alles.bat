@echo off
title Backhand - alles starten
rem Start de server voor het tweede scherm (poort 8080) en daarna de app (http://localhost:4173).
cd /d "%~dp0poc-ipad"
netstat -ano | find ":8080 " | find "LISTENING" >nul
if not %errorlevel%==0 start "Tweede scherm - server (laten staan)" cmd /k node server.js
timeout /t 3 /nobreak >nul
cd /d "%~dp0"
call "Start Backhand.bat"
