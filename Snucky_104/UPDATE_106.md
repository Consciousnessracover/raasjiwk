# Update 106 — character, map and cargo dispatcher

- Corrected measured painted heights for the split walking sprites, keeping character size and feet alignment consistent when turning left/right or up/down.
- Removed only the decorative kiosk placement on the promenade beside the brown pier, west of the hospital, including its collision footprint. The kiosk model remains available elsewhere.
- The large map now uses cached mipmapped textures and mipmap filtering to reduce texture shimmer while swiping. Atlas art is decoded before cropping, so compressed imported artwork remains visible. World textures, map scale and waypoint coordinates are unchanged.
- Added a cargo dispatcher and a dialogue with pickup instructions and access to the existing cargo job menu. Removed the duplicate cargo-terminal map caption.

Earlier traffic-recovery and hospital cargo-save fixes are retained; the save format is unchanged.

Verification uses Godot 4.6.3 on Linux. Focused player/map/cargo checks and fresh rendered interaction checks are recorded for this update. Android hardware was not available, so native touch events were exercised in the desktop build rather than claiming phone verification. The earlier intermittent full-suite shutdown resource diagnostics remain a separate known limitation (see FIXES_105.md).

Open `project.godot` from this complete project folder. This is editable Godot source, not an APK.
