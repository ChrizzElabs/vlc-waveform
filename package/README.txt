VLC Waveform 1.1.3 - native plugin for VLC 3, Windows x64
Deutsche Anleitung: LIESMICH.txt

INSTALLATION
1. Close VLC.
2. Extract the entire ZIP and run Install.cmd. No admin rights are required.
3. Open an audio or video file in VLC as usual.
   Console messages follow the Windows display language: German or English
   (English for other languages). To override it, run Install.cmd -Language en
   or Installieren.cmd -Language de from a command prompt.

PLAYBACK
Click the waveform or seek bar to jump to a position. A paused file stays
paused; press Space to play from that point. The full file is always shown,
with no zoom or dragging. VLC's standard playback controls still work.

Contour, Pulse and Grid each have their own color choice. Slate markers can
be toggled separately. Options contains time fields and the DE/EN panel
switch; click the frame rate to cycle through rates. The panel language is
independent of the installer. Off stops waveform display and new analysis.
Turn it back on with Audio > Visualizations > Wellenform.

For video, the same controls sit below the picture with a shorter waveform.
The saved on/off setting applies when you open a file; Off gives you the
full picture. You can move VLC's floating fullscreen controls if they overlap.

FFmpeg analyzes the first audio track in the background. Results are saved
under %LOCALAPPDATA%\VLCWaveform\cache. The waveform refreshes only when
needed. MP3 files on UNC shares up to 16 MiB may be buffered in RAM to avoid
dropouts; loading them first can take longer. No background service or
additional runtime is needed.

UNINSTALL
Close VLC and run Uninstall.cmd in the package or the installed folder.
Use Uninstall.cmd -Language en or -Language de to override the console
language. The uninstaller restores its VLC settings and preserves later edits.
Backups and the waveform cache are kept.

SOURCES AND LICENSES
Plugin: GPL-2.0-or-later, COPYING.txt and source\plugin.
FFmpeg 9.0.2 audio decoder: LGPL-2.1-or-later, notices in decoder.
The package contains corresponding source, build records and license files.
See WEITERGABE.txt for redistribution and source\QUELLEN.txt for build details.
VLC itself is not bundled or modified.

REQUIREMENTS
Windows x64 and VLC 3.x x64. Video has been tested with local SDR H.264/AAC
MP4/MKV in VLC 3.0.24 with Direct3D11 output and D3D11VA or software decoding.
DXVA2, HDR and streams are outside the video panel's supported scope. Local
files up to 24 hours; slate markers are hints and may miss some claps.
