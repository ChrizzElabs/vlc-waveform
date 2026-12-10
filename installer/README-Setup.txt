VLC Waveform 1.1.3 - Windows Setup
Deutsche Anleitung: LIESMICH-Setup.txt

INSTALL
Close VLC and run VLC-Waveform-Setup-1.1.3-x64.exe. VLC 3.x x64 is required.
Setup proposes a VLC folder that you can change. No admin rights or download
are required. The first dialog lets you choose English or Deutsch. It starts
with the Windows display language and falls back to English for other
languages. For unattended installs, use /LANG=english or /LANG=german.

PLAYBACK
Open an audio or video file as usual. The saved waveform setting applies.
The same controls appear for audio and video; the waveform is shorter
below a video. Click the waveform or seek bar to jump even while paused.
Off restores the full picture. Use Audio > Visualizations > Wellenform
to turn it back on. The panel's own DE/EN choice is independent of Setup.
VLC's floating fullscreen controls can be moved if they overlap the panel.

UNINSTALL
Close VLC and remove VLC Waveform from Windows Settings > Apps > Installed
apps, or choose Uninstall VLC Waveform from Start. The uninstaller uses the
language chosen in Setup. Settings backups and the waveform cache are kept.
Setup and uninstall never close VLC for you.

FILES AND LICENSES
Setup installs under %LOCALAPPDATA%\VLCWaveform. It does not replace VLC
program files. If you launch VLC from another program, restart that program
if it was already running so it sees the updated plugin path.
Plugin: GPL-2.0-or-later, COPYING.txt and source\plugin.
FFmpeg 9.0.2 audio decoder: LGPL-2.1-or-later, notices in decoder.
Full corresponding source is installed under VLCWaveform\source.
See WEITERGABE.txt for redistribution and source\QUELLEN.txt for build details.

REQUIREMENTS
Windows 10/11 x64 and VLC 3.x x64. The video panel was tested with local SDR
H.264/AAC MP4/MKV in VLC 3.0.24 using Direct3D11 output and D3D11VA or software
decoding. It analyzes the first audio track. DXVA2, HDR and streams are outside
the video panel's supported scope. Slate markers are hints.
