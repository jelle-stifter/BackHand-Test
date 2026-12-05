# Backhand + tweede scherm (iPad) bij de klant

## Eenmalig op de pc (Windows, met internet)
1. Download deze repo (Code > Download ZIP) en pak hem uit, of `git clone`.
2. Rechtermuisknop op **`setup-klant.bat`** > **Als administrator uitvoeren** (dubbelklikken kan ook, maar dan wordt de firewall niet gezet).
   Het script installeert Node.js en mkcert (via winget), maakt het certificaat en zet poort 8443 open.
   Op het bureaublad komt `rootCA-voor-iPad.pem`.

## Eenmalig op de iPad
1. Zet `rootCA-voor-iPad.pem` op de iPad (AirDrop of mail) en open het: Instellingen > **Profiel geinstalleerd** > Installeer.
2. Instellingen > Algemeen > Info > **Certificaatvertrouwen** > zet het aan voor het mkcert-certificaat.

## Bij elke wedstrijd
1. Pc en iPad op **hetzelfde wifi-netwerk** (geen gastennetwerk; eigen router of hotspot van een telefoon werkt altijd).
2. Dubbelklik **`Start-alles.bat`**. Er openen een zwart venster (laten staan) en de app op http://localhost:4173.
3. In het zwarte venster staan adressen. Open op de iPad in Safari `https://<pcnaam>.local:8443/ipad`
   (of het adres met cijfers, bv. `https://192.168.1.20:8443/ipad`). Je ziet "Wachten op een goal...".
   Tip: Safari > Delen > **Zet op beginscherm**: dan opent het scherm zonder adresbalk.
4. In de app: open een wedstrijd (Live). Onder "Ongedaan maken" staat **Tweede scherm: verbonden**. Registreer een schot:
   het formulier verschijnt op de iPad.

## Problemen
- iPad-pagina opent niet: probeer het adres met cijfers; controleer dat de firewallregel gezet is (setup als beheerder opnieuw) en dat pc en iPad hetzelfde netwerk hebben.
- Certificaatwaarschuwing in Safari: stap "Certificaatvertrouwen" op de iPad is niet gedaan.
- Wisselt het IP van de pc (ander netwerk)? Draai `setup-klant.ps1` opnieuw (de iPad hoeft dan niets opnieuw).
- De app werkt ook zonder tweede scherm: zet het knopje "Tweede scherm" uit als de server niet draait.

## Op een Mac (niet getest)
Eenmalig: dubbelklik `setup-klant-mac.command` (heeft Homebrew nodig). Bij elke wedstrijd: `Start-alles-mac.command`.
Het certificaat (`~/Desktop/rootCA-voor-iPad.pem`) zet je met AirDrop op de iPad; verder zijn de iPad-stappen gelijk. Kies 'Sta toe' als de Mac vraagt om inkomende verbindingen voor node.
Voor het eerste openen: rechtermuisknop > Open (Mac blokkeert gedownloade scripts), of `chmod +x *.command` in Terminal.
