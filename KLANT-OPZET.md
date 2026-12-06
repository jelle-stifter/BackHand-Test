# Backhand + tweede scherm (iPad) bij de klant

**Geen certificaat meer nodig.** De iPad opent gewoon een http-adres. Geen internet nodig in de zaal.

## Eenmalig op de pc/Mac (met internet)
- **Windows:** rechtermuisknop op `setup-klant.bat` > **Als administrator uitvoeren** (installeert Node.js, zet poort 8080 open).
- **Mac:** in Terminal in de map: `xattr -dr com.apple.quarantine .` en daarna `bash setup-klant-mac.command` (installeert Node.js via Homebrew).

## Verbinden zonder internet
- Pc/Mac en iPad op **hetzelfde netwerk**: eigen router, hotspot van een telefoon, of een **kabel** (USB-C-ethernetadapters + kabel; wacht ~30 sec tot beide een 169.254-adres hebben, zet wifi op de iPad uit).

## Bij elke wedstrijd
1. **Windows:** dubbelklik `Start-alles.bat`. **Mac:** `bash Start-alles-mac.command` (kies "Sta toe" voor node bij de vraag over inkomende verbindingen).
2. Er opent een zwart venster (laten staan) met adressen, en de app op http://localhost:4173.
3. Open op de iPad in Safari het adres uit het zwarte venster, bv. `http://MacBook-Air.local:8080/ipad` of `http://169.254.x.x:8080/ipad`. Je ziet "Wachten op een goal..." met een groene balk. Safari zegt "Niet beveiligd": dat is normaal, er gaat niets over internet.
4. Tip: Safari > Delen > **Zet op beginscherm**, dan opent het scherm zonder adresbalk.
5. In de app: open een wedstrijd (Live). Onder "Ongedaan maken" staat **Tweede scherm: verbonden**. Registreer een schot: het formulier verschijnt op de iPad.

## Problemen
- iPad-pagina opent niet: zelfde netwerk? Probeer het adres met cijfers. Windows: firewallregel gezet (setup als beheerder)? Mac: node toestaan.
- Naam met `.local` werkt niet: gebruik het adres met cijfers uit het zwarte venster.
- De app werkt ook zonder tweede scherm: zet het knopje "Tweede scherm" uit als de server niet draait.
- Oude setup met certificaat (https, poort 8443) werkt nog steeds als `poc-ipad/certs` bestaat, maar is niet meer nodig.
