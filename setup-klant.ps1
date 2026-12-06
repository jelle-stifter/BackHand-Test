# Eenmalige installatie op de pc van de klant (Windows). Gebruik liever setup-klant.bat (rechtermuisknop > Als administrator uitvoeren).
# Er is GEEN certificaat meer nodig: het tweede scherm werkt met gewone http.
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
function Has($n) { [bool](Get-Command $n -ErrorAction SilentlyContinue) }
function Refresh-Path { $env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User') }

Write-Host '1/3 Node.js' -ForegroundColor Cyan
if (-not (Has node)) { winget install -e --id OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements; Refresh-Path }
if (-not (Has node)) { throw 'Node.js is niet gevonden. Installeer Node.js LTS van nodejs.org, sluit dit venster en start het script opnieuw.' }

Write-Host '2/3 Onderdelen van het tweede scherm (npm install)' -ForegroundColor Cyan
Push-Location "$here\poc-ipad"
npm install
Pop-Location

Write-Host '3/3 Firewall (poort 8080)' -ForegroundColor Cyan
netsh advfirewall firewall delete rule name="poc-ipad 8080" | Out-Null
netsh advfirewall firewall add rule name="poc-ipad 8080" dir=in action=allow protocol=TCP localport=8080 profile=any | Out-Null
if ($LASTEXITCODE -eq 0) { Write-Host 'Firewallregel gezet.' }
else { Write-Warning 'Firewallregel NIET gezet (geen beheerder). Start dit script opnieuw als beheerder, anders bereikt de iPad de pc niet.' }
Write-Host ''
Write-Host 'KLAAR. Geen certificaat nodig.' -ForegroundColor Green
Write-Host 'Starten bij elke wedstrijd: dubbelklik op Start-alles.bat. Open op de iPad in Safari het adres uit het zwarte venster (http://...:8080/ipad).'
Read-Host 'Druk op Enter om te sluiten'
