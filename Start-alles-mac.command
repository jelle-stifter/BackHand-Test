#!/bin/bash
# Start de server voor het tweede scherm (poort 8080) en de app (http://localhost:4173). Niet getest op een echte Mac.
cd "$(dirname "$0")"
for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [ -x "$b" ] && eval "$($b shellenv)"; done
( cd poc-ipad && node server.js ) &
( cd site && python3 -m http.server 4173 --bind 127.0.0.1 ) >/dev/null 2>&1 &
sleep 3
open "http://localhost:4173"
echo "Laat dit venster open. Stoppen: sluit dit venster (of Ctrl+C)."
wait
