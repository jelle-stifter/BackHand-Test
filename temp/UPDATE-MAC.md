# Update op de Mac (kopieer en plak in Terminal)

1. Terminal openen, typ `cd ` (met spatie), sleep de **oude** map in het venster, Enter.
2. Dit plakken en Enter (haalt de nieuwste versie op, laat gegevens staan):

```
curl -L https://github.com/jelle-stifter/BackHand-Test/archive/refs/heads/main.zip -o /tmp/bh.zip
rm -rf /tmp/bh && unzip -q /tmp/bh.zip -d /tmp/bh
rsync -a --exclude certs --exclude data --exclude node_modules /tmp/bh/BackHand-Test-main/ ./
```

3. Starten (geen certificaat meer nodig):

```
bash Start-alles-mac.command
```

4. Op de iPad in Safari: `http://MacBook-Air.local:8080/ipad` (het certificaatprofiel op de iPad is niet meer nodig).
5. In de browser de app twee keer verversen met Cmd+Shift+R.

Eerste keer installeren (nog niets op de Mac):

```
xattr -dr com.apple.quarantine .
bash setup-klant-mac.command
```
