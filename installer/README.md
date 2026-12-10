# Windows Setup / Windows-Setup

## English

Build the English/German installer from the prepared offline package. Use the
same version for package, installer and isolated tests.

```powershell
.\native\installer\build-setup.ps1 -Version 1.1.3 -TestSetup
.\native\installer\test-setup.ps1 -Version 1.1.3 -Language english
.\native\installer\test-setup.ps1 -Version 1.1.3 -Language german
.\native\installer\build-setup.ps1 -Version 1.1.3
```

Inno Setup proposes the Windows display language. The first dialog offers
English and German; `/LANG=english` or `/LANG=german` sets it for unattended
installation. Uninstall uses the language selected at setup time. The
offline installer requires no admin rights and does not close VLC.
The test installer uses a separate AppId, Start menu group and profile.

## Deutsch

`build-setup.ps1` erstellt den deutsch-englischen Inno-Setup-Assistenten aus dem bereits
geprüften Offline-Paket unter `dist/VLC-Waveform-<Version>-x64`.
Keine neue DLL-Kompilierung. `-Version` wählt die Paketfassung für Bau und Test.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File native\installer\prepare-compiler.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File native\installer\build-setup.ps1 -Version 1.1.3 -TestSetup
powershell -NoProfile -ExecutionPolicy Bypass -File native\installer\test-setup.ps1 -Version 1.1.3 -Language english
powershell -NoProfile -ExecutionPolicy Bypass -File native\installer\test-setup.ps1 -Version 1.1.3 -Language german
powershell -NoProfile -ExecutionPolicy Bypass -File native\installer\build-setup.ps1 -Version 1.1.3
```

Der offizielle Compiler wird hash- und signaturgeprüft portabel im lokalen
Build-Cache eingerichtet. Das fertige Setup ist ohne eigenes Zertifikat **nicht signiert**.

Installation pro Benutzer nach `%LOCALAPPDATA%\VLCWaveform`, ohne Adminrechte,
Internetdownload, Browser oder automatischen VLC-Start. Registrierung in Windows
Apps und Startmenü; native Deinstallation mit Rückbau der Plugin-Einstellungen.
Laufende VLC-Prozesse werden nicht beendet; Setup und Deinstallation lehnen ab.
VLC 3.x x64 muss bereits installiert sein.
Deutsch und Englisch stehen im ersten Dialog zur Wahl; die
Windows-Anzeigesprache ist vorausgewählt. `/LANG=german` oder `/LANG=english`
wählt bei automatischer Installation die Sprache fest. Die Deinstallation
übernimmt die beim Setup gewählte Sprache.

Die Testfassung hat eine eigene AppId, ein eigenes Startmenü und ein Sandboxprofil.
Sie verändert weder die echte VLC-Konfiguration noch den Benutzer-Plugin-Pfad.
Geprüft: ungültiger VLC-Pfad, laufendes VLC, vollständige Installation,
Wiederinstallation, Windows-Apps-Eintrag, DLL-Prüfsumme und Decodergröße,
Deinstallation, Erhalt geänderter Einstellungen und unverändertes echtes Profil.
Nur selbst gestartete, kopflose VLC-Testprozesse werden anschließend beendet.
Prüfprotokolle: `native/test-results/release-<Version>/setup-exe-test-*.json`.

Das Setup enthält den projektgebundenen LGPL-2.1-or-later-FFmpeg-9.0.2-Build
samt passenden vollständigen Quellen und Bauinformationen. Lizenz- und
Weitergabehinweise liegen im Paket; kein Gyan-Allzweckbuild mehr.
