## Open VLC as usual for audio and video

1. Close VLC and run `VLC-Waveform-Setup-1.1.1-x64.exe`.
2. Open an audio or video file in VLC the usual way.
3. Choose **Audio → Visualizations → Wellenform** (German: **Audio →
   Visualisierungen → Wellenform**) to show the waveform.

Click the waveform or seek bar to jump to a cue, even in pause. The video
waveform appears below the picture in the same window. **Off** restores the
full picture. Contour, Pulse, Grid, time fields and optional slate markers
are available as before. Updating removes the separate video shortcut from
1.1.0; the installer preserves your VLC hardware-decoding setting.

Tested with local SDR H.264/AAC MP4 and MKV in VLC 3.0.24 x64 with Direct3D11
video output. The video panel can keep D3D11VA hardware decoding active
and also works with software decoding. DXVA2, HDR and streams are outside
the video panel's supported scope. Analysis uses the first audio track.

The unsigned installer runs offline without administrator rights. A ZIP
package, full source archive, licenses and SHA-256 checksums are also included.
