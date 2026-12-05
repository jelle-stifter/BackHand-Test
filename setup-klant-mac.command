#!/bin/bash
# Eenmalige installatie op een Mac. Dubbelklik (of: chmod +x setup-klant-mac.command, dan dubbelklik).
# Niet getest op een echte Mac: lees eventuele fouten in dit venster.
set -e
cd "$(dirname "$0")"
echo "1/4 Homebrew, Node.js en mkcert"
# Homebrew kan op een van deze plekken staan (Apple Silicon of Intel); zet hem in het pad van dit venster.
for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$($b shellenv)"; done
if ! command -v brew >/dev/null; then
  echo "Homebrew ontbreekt: wordt nu geinstalleerd. Je Mac-wachtwoord wordt gevraagd (je ziet het typen niet) en het kan een paar minuten duren."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$($b shellenv)"; done
fi
if ! command -v brew >/dev/null; then
  echo "Homebrew is niet gelukt. Installeer het met de hand vanaf https://brew.sh en start dit script opnieuw."; read -n 1 -s -r -p "Druk op een toets"; exit 1
fi
command -v node >/dev/null || brew install node
command -v mkcert >/dev/null || brew install mkcert
mkcert -install
echo "2/4 Onderdelen van het tweede scherm"
( cd poc-ipad && npm install )
echo "3/4 Certificaat voor deze Mac"
NAME="$(scutil --get LocalHostName 2>/dev/null || hostname -s)"
IPS="$(ifconfig | awk '/inet / && $2 != "127.0.0.1" {print $2}' | tr '\n' ' ')"
mkdir -p poc-ipad/certs
mkcert -cert-file poc-ipad/certs/server.pem -key-file poc-ipad/certs/server-key.pem "$NAME.local" localhost 127.0.0.1 ::1 $IPS
echo "4/4 Certificaat voor de iPad op het bureaublad"
cp "$(mkcert -CAROOT)/rootCA.pem" "$HOME/Desktop/rootCA-voor-iPad.pem"
echo
echo "KLAAR. Zet ~/Desktop/rootCA-voor-iPad.pem met AirDrop op de iPad en installeer + vertrouw het profiel"
echo "(Instellingen > Profiel gedownload; Instellingen > Algemeen > Info > Certificaatvertrouwen)."
echo "Start bij elke wedstrijd: Start-alles-mac.command. Kies 'Sta toe' als de Mac vraagt om inkomende verbindingen voor node."
read -n 1 -s -r -p "Druk op een toets om te sluiten"
