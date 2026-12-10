# Changelog

## 1.1.3 - 2026-12-10

- English and German install and uninstall flows for Setup and ZIP.
- Keep the 1.1.2 playback engine and waveform panel unchanged.

## 1.1.2 - 2026-12-09

- Fix direct video opens: a saved enabled waveform appears without reselecting
  the VLC menu item. A saved **Off** remains off.
- Audio and video show the same controls, colors, time display and seek bar.
  The waveform is shorter below the video.

## 1.1.1 - 2026-12-09

- Start VLC as usual for both audio and video. Select **Audio > Visualizations >
  Wellenform** to show the panel.
- Compose the video and waveform directly with Direct3D11 when VLC 3.0.24
  uses D3D11VA, retaining hardware decoding.
- On update, remove the old video shortcut and preserve the existing hardware
  decoding preference.

## 1.1.0 - 2026-12-09

- Optional compact waveform below the video in the same VLC window, with
  click-to-seek even while paused.
- Added a Start menu entry that enables software decoding for the video
  waveform without changing the decoding preference for regular VLC launches.
- Off restores the full video and shows where to re-enable the waveform.
- One frame-rate button; clear separators for frames and milliseconds.
- Tested with local SDR H.264/AAC MP4 and MKV in VLC 3.0.24 x64.

## 1.0.5 - 2026-11-21

- One Audio > Visualizations > Waveform entry. Re-enabling starts in Contour.
- Contour, Pulse and Grid have independent saved colors; Grid shows measured peaks.
- Optional slate-clap markers, independently of the display style. Detection is not exhaustive.
- Toggle hours, minutes, seconds, milliseconds and frame count separately. Frame rate is a separate setting. With hours hidden, the clock continues from `59:59` to `60:00` without shifting seconds.
- The waveform cache is saved only after regular pipe EOF and a successful FFmpeg exit. Old cache entries are rebuilt on demand.

## 1.0.4 - 2026-11-11

First public release.

- Full-file waveform visualization for WAV, FLAC, MP3 and M4A
- Click-to-seek navigation; seeking from pause keeps playback paused
- Three predefined views: Standard, Compact and Contrast with custom icons
- Enable/disable switch, re-enable through VLC's Audio > Visualizations menu
- Optional read-ahead buffer for MP3 files on network shares (up to 16 MiB)
- Offline per-user installer (no administrator rights), complete matching
  sources and licenses included

Versions 1.0.0 to 1.0.3 were internal development states and were never
published.
