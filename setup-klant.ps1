# Eenmalige installatie op de pc van de klant (Windows). Rechtermuisknop > "Met PowerShell uitvoeren",
# of: powershell -ExecutionPolicy Bypass -File setup-klant.ps1   (liefst als beheerder, voor de firewall).
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
function Has($n) { [bool](Get-Command $n -ErrorAction SilentlyContinue) }
function Refresh-Path { $env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User') }

Write-Host '1/5 Node.js' -ForegroundColor Cyan
if (-not (Has node)) { winget install -e --id OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements; Refresh-Path }
if (-not (Has node)) { throw 'Node.js is niet gevonden. Installeer Node.js LTS van nodejs.org, sluit dit venster en start het script opnieuw.' }

Write-Host '2/5 mkcert (lokaal certificaat)' -ForegroundColor Cyan
if (-not (Has mkcert)) { winget install -e --id FiloSottile.mkcert --accept-source-agreements --accept-package-agreements; Refresh-Path }
if (-not (Has mkcert)) { throw 'mkcert is niet gevonden. Sluit dit venster en start het script opnieuw (of installeer: winget install FiloSottile.mkcert).' }
mkcert -install

Write-Host '3/5 Onderdelen van het tweede scherm (npm install)' -ForegroundColor Cyan
Push-Location "$here\poc-ipad"
npm install
Write-Host '4/5 Certificaat voor deze pc' -ForegroundColor Cyan
& "$here\poc-ipad\setup-cert.ps1"
Pop-Location

Write-Host '5/5 Firewall (poort 8443) en certificaat voor de iPad' -ForegroundColor Cyan
netsh advfirewall firewall delete rule name="poc-ipad 8443" | Out-Null
netsh advfirewall firewall add rule name="poc-ipad 8443" dir=in action=allow protocol=TCP localport=8443 profile=any | Out-Null
if ($LASTEXITCODE -eq 0) { Write-Host 'Firewallregel gezet.' }
else { Write-Warning 'Firewallregel NIET gezet (geen beheerder). Start dit script opnieuw als beheerder, anders bereikt de iPad de pc niet.' }
$root = Join-Path (mkcert -CAROOT) 'rootCA.pem'
$desk = [Environment]::GetFolderPath('Desktop')
Copy-Item $root "$desk\rootCA-voor-iPad.pem" -Force
Write-Host ''
Write-Host 'KLAAR.' -ForegroundColor Green
Write-Host "Op het bureaublad staat rootCA-voor-iPad.pem. Zet dat op de iPad (AirDrop of mail), installeer het profiel en zet het aan:"
Write-Host '  Instellingen > Profiel geinstalleerd, en daarna Instellingen > Algemeen > Info > Certificaatvertrouwen.'
Write-Host "Starten bij elke wedstrijd: dubbelklik op Start-alles.bat. Open op de iPad in Safari het adres dat in het zwarte venster staat (.../ipad)."
Read-Host 'Druk op Enter om te sluiten'
