@echo off
title Backhand - eenmalige installatie
rem Draait setup-klant.ps1 zonder dat Windows het script blokkeert, en laat het venster open zodat je fouten kunt lezen.
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ChildItem -Recurse -File | Unblock-File; & '%~dp0setup-klant.ps1'"
echo.
echo Klaar of gestopt. Staat er hierboven een rode fout? Maak er een foto van.
pause
