#!/bin/bash
# Eenmalige installatie op een Mac. Start met:  bash setup-klant-mac.command
# Er is GEEN certificaat meer nodig: het tweede scherm werkt met gewone http. Niet getest op een echte Mac.
set -e
cd "$(dirname "$0")"
echo "1/2 Homebrew en Node.js"
for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$($b shellenv)"; done
if ! command -v node >/dev/null; then
  if ! command -v brew >/dev/null; then
    echo "Homebrew ontbreekt: wordt nu geinstalleerd. Je Mac-wachtwoord wordt gevraagd (je ziet het typen niet), het kan een paar minuten duren."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$($b shellenv)"; done
  fi
  command -v brew >/dev/null || { echo "Homebrew is niet gelukt. Installeer het met de hand vanaf https://brew.sh of installeer Node.js van nodejs.org en start dit script opnieuw."; read -n 1 -s -r -p "Druk op een toets"; exit 1; }
  brew install node
fi
echo "2/2 Onderdelen van het tweede scherm"
( cd poc-ipad && npm install )
echo
echo "KLAAR. Geen certificaat nodig."
echo "Start bij elke wedstrijd:  bash Start-alles-mac.command   Kies 'Sta toe' als de Mac vraagt om inkomende verbindingen voor node."
read -n 1 -s -r -p "Druk op een toets om te sluiten"
