# Peti-Apa-Phoenix — Connect IQ starter project

This is a **starter source project**, not a compiled/installable watch-face file yet.

## Target
- Garmin fēnix 8 (AMOLED family)
- Connect IQ watch-face app
- Monkey C source

## Files
- `manifest.xml` — Connect IQ app metadata
- `source/PetiPhoenixApp.mc` — app entry point
- `source/PetiPhoenixView.mc` — initial watch-face drawing
- `resources/strings/strings.xml` — app name
- `resources/drawables/drawables.xml` — launcher icon declaration

## Important
The project must be built with the Garmin Connect IQ SDK and checked against the exact watch model/device profile before installation. This starter intentionally draws the basic PETI APA digital face only. Steps, heart rate, battery, weekly running distance, VO2 max, and the decorative Phoenix artwork are not wired in this first build.

The launcher icon file `resources/drawables/launcher.png` is a simple placeholder and should be replaced with a suitable PNG before building if the SDK requires it.
