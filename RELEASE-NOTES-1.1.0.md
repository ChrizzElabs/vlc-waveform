## Waveform below the video

VLC Waveform now puts a compact, clickable waveform beneath the video in the
same VLC window. Click the waveform or its seek bar to jump to a cue, even
when playback is paused. Contour, Pulse, Grid, colors and optional slate
markers are available in the video view. **Off** restores the full video
and shows how to turn the waveform back on.

The frame-rate button cycles through the available rates. Frames and
milliseconds are marked and separated, for example `00:13 | 18f | 720ms`.

## Installation and use

1. Close VLC and run `VLC-Waveform-Setup-1.1.0-x64.exe`.
2. For audio, launch VLC as usual. For video, open **VLC Waveform →
   VLC mit Video-Wellenform** from the Windows Start menu and open the file.
3. If the panel is off, choose **Audio → Visualizations → Wellenform**
   (German: **Audio → Visualisierungen → Wellenform**).

The video shortcut uses software decoding for that VLC launch. Tested
with local SDR H.264/AAC MP4 and MKV in VLC 3.0.24 x64 on Windows.
The waveform is calculated from the first audio track. Slate markers are
hints; they can miss claps. HDR and streams are outside the verified scope.

The installer is unsigned and works offline without administrator rights.
The release includes the ZIP package, full corresponding sources, and
`SHA256SUMS.txt` for download verification.
