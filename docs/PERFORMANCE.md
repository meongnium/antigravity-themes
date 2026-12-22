# Performance and architecture notes

This document records the measured resource usage and engineering trade-offs behind `midnight-yatai` (`v3.0.0`).

## Summary comparison

Measurements are taken against a `960x540` RGBA wallpaper pipeline (`1.98 MB` decoded per frame):

| Pipeline | Frames and rate | Decode CPU (1 core) | GPU texture upload | Max decoded RAM cache | Disk footprint |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `v2.2.0` baseline | `16f @ 8fps` | `6.9-8.0%` (`7.1-9.1 ms/f`) | `15.8 MB/s` | `31.6 MB` | `4.17 MiB` (4 scenes, 8 WebPs) |
| `v3.0.0` Living | `10f @ 5fps` | `3.6-4.5%` | `9.9 MB/s` (`-37.5%`) | `19.8 MB` (`-37.5%`) | `6.41 MiB` (8 scenes, 24 WebPs) |
| `v3.0.0` Eco Chat | `1f q85` (static) | `0.0%` (`-100%`) | `0.0 MB/s` (`-100%`) | `1.98 MB` (`-94%`) | `48.6-95.8 KiB` per scene |

On an 8+ core laptop, `3.6-4.5%` of one core corresponds to roughly `0.3-0.5%` total CPU utilization while animating. Only **1 scene** is decoded and held in memory at any moment, regardless of how many scenes sit on disk.

## Per-scene disk footprint (`v3.0.0`)

| Scene folder | `home.webp` (10f @ 5fps) | `chat.webp` (10f @ 5fps) | `chat-static.webp` (1f q85) | Scene total |
| :--- | ---: | ---: | ---: | ---: |
| `01-kyoto` | `508.3 KiB` | `403.6 KiB` | `87.9 KiB` | `999.8 KiB` |
| `02-ginzan` | `530.6 KiB` | `319.3 KiB` | `84.1 KiB` | `934.0 KiB` |
| `03-fuji` | `366.9 KiB` | `317.8 KiB` | `85.0 KiB` | `769.7 KiB` |
| `04-shinjuku` | `546.9 KiB` | `331.9 KiB` | `73.3 KiB` | `952.1 KiB` |
| `05-arashiyama` | `523.2 KiB` | `339.5 KiB` | `95.8 KiB` | `958.5 KiB` |
| `06-hanabi` | `555.8 KiB` | `296.6 KiB` | `68.8 KiB` | `921.2 KiB` |
| `07-kamakura` | `233.4 KiB` | `166.7 KiB` | `48.6 KiB` | `448.6 KiB` |
| `08-miyajima` | `285.7 KiB` | `232.5 KiB` | `57.8 KiB` | `576.1 KiB` |
| **Total (24 files)** | | | | **6,559.9 KiB (6.41 MiB)** |

For direct comparison on the original 4 scenes (`01-kyoto` through `04-shinjuku`), moving from `16f @ 8fps` to `10f @ 5fps` plus static Eco variants dropped the animated WebP set from `4.17 MiB` to `3.25 MiB` (`-22%`).

## Engineering choices

### 1. Animated WebP over CSS-animated SVG

Antigravity loads `.svg` wallpapers through `<img src="data:image/svg+xml,...">`. Inside Chromium's `SVGImage` container, Blink cannot reliably promote CSS-animated sub-elements onto independent GPU compositor layers, which falls back to CPU re-rasterization at 60fps. Moving to `960x540` animated WebP at `5fps` produces deterministic delta decoding at one-twelfth the frame rate and keeps crisp 32-bit pixel art detail.

### 2. Leaving `allow_mixed=True` disabled

During encoding experiments, enabling `allow_mixed=True` allowed WebP to insert lossless `VP8L` delta frames inside an animated container. On our benchmark clips, that saved roughly `4 KiB` per file while nearly doubling CPU decode time (`8.58 ms/f` up to `15.61 ms/f`). All `v3.0.0` animated assets use lossy VP8 frames with:

```text
method=4, quality=80, minimize_size=True, allow_mixed=False
```

### 3. Eco Mode for Chat view

Chat view is where developers read code and long text responses. Toggling **Eco Mode (Static Chat)** in the control panel swaps `wallpapers.chat.src` from `chat.webp` to `chat-static.webp` (`1` frame, `quality=85`), bringing Chat CPU decode and GPU texture upload to `0.0` while keeping the Home screen animated at `5fps`. `scripts/rotate-theme.mjs` preserves the active `chat-static.webp` suffix across scheduled scene rotations.

### 4. In-place UTF-8 writes for rotation

Antigravity watches the active theme JSON file on disk. Replacing `themes/midnight-yatai.json` via write-then-rename (`fs.renameSync` or `Move-Item -Force`) triggers a file-delete event on NTFS, which can cause Antigravity to fall back to Default Dark. `scripts/rotate-theme.mjs` writes in place as UTF-8 without BOM via `fs.writeFileSync`, so watchers receive only a modification event.

### 5. Bundled MCP server and zero-RAM OS scheduler

The control panel ships without `node_modules/`. All server logic and the MCP App SDK are pre-bundled into two files:

- `mcp/server.mjs`: `721.7 KiB` (`162 ms` cold start, `0.0%` idle CPU, `35.6 MB` private memory / `61.3 MB` working set on Node.js 24, where a bare `node.exe` baseline sits around `50.7 MB` RSS; tool responses stay around `517 B` because thumbnails live inside the UI bundle).
- `mcp/control.html`: `697.0 KiB` (bundled Material Design 3 panel UI, MCP App client SDK, and inline `640x360` WebP `q=82` thumbnails for all 8 scenes; `453.1 KiB` base64 JSON, loaded fresh from disk on panel open).

Scheduled scene rotation delegates to the host OS instead of keeping a background timer process alive:

- **Windows**: Task Scheduler invokes `wscript.exe` on `scripts/rotate-hidden.vbs` (zero console flash, portable path resolved from `WScript.ScriptFullName`), running `node scripts/rotate-theme.mjs`.
- **Linux and macOS**: `crontab` invokes `process.execPath` on `scripts/rotate-theme.mjs`.

Both schedulers hold `0 MB` idle RAM and wake for roughly `50 ms` per rotation interval.

### 6. Side Panel visibility constraint

Antigravity registers MCP tool names in the form `mcp_<plugin>_<server>_<tool>` and validates them against `^[a-zA-Z0-9_-]{1,64}$`. Earlier builds used a 71-character namespaced name and were hidden from the Side Panel. Shortening the server key to `ui` and the tool name to `open_panel` yields `mcp_midnight-yatai_ui_open_panel` (32 characters), keeping the panel accessible from **Side Panel > `Plugins >` > Midnight Yatai**.
