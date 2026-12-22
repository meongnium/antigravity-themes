# antigravity-themes

A multi-theme repository for **Antigravity** containing dark color palettes, animated pixel-art wallpapers, and a built-in UI control panel. One repository holds every theme plugin, with single-command installers for Windows, Linux, and macOS.

<img src="plugins/midnight-yatai/assets/scenes/01-kyoto/home.webp" alt="Midnight Yatai Kyoto Gion animated pixel-art wallpaper at 5fps" width="100%" />

<sub>Midnight Yatai (`01-kyoto`): 960x540 animated WebP running at 5fps with 3-depth drifting sakura, glowing chochin lanterns, and obsidian-midnight grading.</sub>

## Quick install

### Linux, macOS, and Oracle Cloud VPS

Install all themes:

```bash
curl -fsSL https://raw.githubusercontent.com/meongnium/antigravity-themes/main/install.sh | bash
```

Install one theme only:

```bash
curl -fsSL https://raw.githubusercontent.com/meongnium/antigravity-themes/main/install.sh | bash -s midnight-yatai
```

### Windows (PowerShell)

Install all themes:

```powershell
irm https://raw.githubusercontent.com/meongnium/antigravity-themes/main/install.ps1 | iex
```

From a local clone, list or install a specific theme:

```powershell
.\install.ps1 -List
.\install.ps1 -Theme midnight-yatai
```

On Linux/macOS, `./install.sh --list` prints available themes. To update any installed theme later, rerun the same install command (it replaces the plugin directory cleanly).

## Themes

| Folder | Theme | Version | Summary | Presets |
| :--- | :--- | :--- | :--- | :--- |
| [`plugins/midnight-yatai`](plugins/midnight-yatai) | **Midnight Yatai** | `3.0.0` | Off-black obsidian (`#070E15`) palette, `#EEDB8B` gold accents, `#84C0E3` code text, 8 animated Japanese night scenes, Eco Mode, and Side Panel UI | `Midnight Yatai` (auto-rotate) + 8 fixed scene presets |

## Midnight Yatai scenes

All 8 scenes animate natively on GitHub below. Each scene ships in three `960x540` WebP variants: `home.webp` (10f @ 5fps), `chat.webp` (10f @ 5fps), and `chat-static.webp` (1f `q85` for Eco Mode). Total disk size across all 24 WebPs is **6.41 MiB**.

<table>
  <tr>
    <td width="50%">
      <img src="plugins/midnight-yatai/assets/scenes/01-kyoto/home.webp" alt="Kyoto Gion animated scene" width="100%" />
      <br /><strong>Kyoto Gion</strong> (<code>midnight-kyoto</code>)
      <br /><sub>Yasaka Pagoda, chochin lanterns, 3-depth yozakura petals, fireflies, shooting star.</sub>
    </td>
    <td width="50%">
      <img src="plugins/midnight-yatai/assets/scenes/02-ginzan/home.webp" alt="Ginzan Onsen animated scene" width="100%" />
      <br /><strong>Ginzan Onsen</strong> (<code>midnight-ginzan</code>)
      <br /><sub>Snowy ryokan inns, arched bridge, 3-depth pixel snow, rising thermal steam.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%">
      <img src="plugins/midnight-yatai/assets/scenes/03-fuji/home.webp" alt="Mt. Fuji animated scene" width="100%" />
      <br /><strong>Mt. Fuji</strong> (<code>midnight-fuji</code>)
      <br /><sub>Chureito Pagoda, vermilion Torii, lake ripples, fireflies, 2 shooting stars.</sub>
    </td>
    <td width="50%">
      <img src="plugins/midnight-yatai/assets/scenes/04-shinjuku/home.webp" alt="Shinjuku Yokocho animated scene" width="100%" />
      <br /><strong>Shinjuku Yokocho</strong> (<code>midnight-shinjuku</code>)
      <br /><sub>Lantern food alley, 2-depth rain, puddle splashes, ramen steam.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%">
      <img src="plugins/midnight-yatai/assets/scenes/05-arashiyama/home.webp" alt="Arashiyama Bamboo and Momiji animated scene" width="100%" />
      <br /><strong>Arashiyama</strong> (<code>midnight-arashiyama</code>)
      <br /><sub>Takegaki bamboo grove, vermilion bridge, 3-depth autumn maple leaves, fireflies.</sub>
    </td>
    <td width="50%">
      <img src="plugins/midnight-yatai/assets/scenes/06-hanabi/home.webp" alt="Sumida Hanabi animated scene" width="100%" />
      <br /><strong>Sumida Hanabi</strong> (<code>midnight-hanabi</code>)
      <br /><sub>Yakatabune boats, Sumida bridge, blooming pixel fireworks, river ripples.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%">
      <img src="plugins/midnight-yatai/assets/scenes/07-kamakura/home.webp" alt="Kamakura Enoden animated scene" width="100%" />
      <br /><strong>Kamakura Enoden</strong> (<code>midnight-kamakura</code>)
      <br /><sub>Seaside fumikiri crossing, alternating red flashers, moonlit ocean glints.</sub>
    </td>
    <td width="50%">
      <img src="plugins/midnight-yatai/assets/scenes/08-miyajima/home.webp" alt="Miyajima Torii animated scene" width="100%" />
      <br /><strong>Miyajima Torii</strong> (<code>midnight-miyajima</code>)
      <br /><sub>Itsukushima floating gate, kairo corridors, bobbing toro nagashi water lanterns.</sub>
    </td>
  </tr>
</table>

## Palette and readability

Midnight Yatai avoids pure `#000000`. The base surface sits at `#070E15` with `#050A10` for the sidebar rail and `#0C1722` for card surfaces, paired with warm pale-gold buttons (`#EEDB8B`) and ice-blue code text (`#84C0E3`). Every UI pair meets WCAG AA contrast targets.

<img src="docs/assets/palette.svg" alt="Midnight Yatai color tokens and WCAG contrast ratios" width="100%" />

In Chat view, `assets/chat-column-scrim.svg` places a horizontal `#070E15` gradient (`0 -> 0.48 -> 0.72 -> 0.72 -> 0.48 -> 0`) behind the centered text column. Background scenes remain visible on both margins while prose and syntax-highlighted code keep full legibility.

<img src="docs/assets/chat-readability.png" alt="Chat view readability preview showing horizontal scrim over Kyoto Gion" width="100%" />

## Plugin features and control panel

Midnight Yatai ships an interactive MCP App (`midnight-yatai_ui`) with zero `node_modules/` inside the plugin folder. It runs as a single bundled `server.mjs` (`721.7 KiB`) plus `control.html` (`697.0 KiB`, including inline `640x360` WebP thumbnails for instant sharp rendering and tiny tool responses).

<p align="center">
  <img src="docs/assets/control-panel.png" alt="Midnight Yatai Side Panel control UI with 2x4 scene grid, Auto-Rotate, and Eco Mode" width="480" />
</p>

What you can control without opening a terminal:

- Open the panel from **Side Panel > `Plugins >` > Midnight Yatai**, or from the **left sidebar** full-page view.
- Toggle **Auto-Rotate Wallpaper** using native OS schedulers (Windows Task Scheduler via `rotate-hidden.vbs`, or Linux/macOS `crontab`) with `0 MB` idle RAM.
- Choose rotation intervals of `5m`, `10m`, `15m`, `30m`, or `60m`, jump immediately with **Next Scene**, or click **Remove Schedule**.
- Toggle **Eco Mode (Static Chat)** to serve a single-frame `q85` WebP in Chat (`0%` CPU/GPU upload) while keeping Home animated at 5fps.
- Switch between **Midnight Yatai** (auto-rotating) and any of the 8 fixed single-scene presets via **Settings > Appearance > Preset** or **Plugins > Midnight Yatai > Apply**.

If you install or update while Antigravity is running, restart the app once (or click **Restart** on `midnight-yatai_ui` under the **Plugins** tab) so the control panel registers.

## Measured performance

Benchmarks recorded on the target laptop against a `960x540` wallpaper pipeline:

<img src="docs/assets/benchmarks.svg" alt="Resource usage chart comparing v2.2 baseline, v3.0 Living 5fps, and v3.0 Eco Mode" width="100%" />

| Mode | Resolution and FPS | CPU decode (1 core) | GPU upload | Decoded RAM cache | Disk footprint |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `v2.2` baseline | `960x540` (`16f @ 8fps`) | `6.9-8.0%` | `15.8 MB/s` | `31.6 MB` | `4.17 MiB` (4 scenes) |
| `v3.0` Living | `960x540` (`10f @ 5fps`) | `3.6-4.5%` | `9.9 MB/s` | `19.8 MB` | `6.41 MiB` (all 24 files) |
| `v3.0` Eco Chat | `960x540` (`1f q85`) | `0.0%` | `0.0 MB/s` | `1.98 MB` | `48.6-95.8 KiB` / scene |

Three engineering choices drove the footprint down:

1. Animated WebP beats CSS-animated SVG inside `<img>` tags, because Chromium re-rasterizes `SVGImage` frames at 60fps on the CPU.
2. WebP `allow_mixed=True` is turned off intentionally; lossless VP8L delta frames nearly doubled decode time (`8.58 ms/f` to `15.61 ms/f`) for roughly `4 KiB` of disk savings.
3. `scripts/rotate-theme.mjs` writes `themes/midnight-yatai.json` in place as UTF-8 without BOM so NTFS file watchers emit a modify event rather than a delete event.

Full per-scene measurements, MCP server memory numbers, and encoding flags are documented in [docs/PERFORMANCE.md](docs/PERFORMANCE.md).

## Requirements on Linux and Oracle Cloud VPS

Color themes and static/animated wallpapers need no extra dependencies. For auto-rotation and the control panel:

- **Node.js >= 18**
- **Active cron daemon**:
  - Ubuntu / Debian: `sudo apt install -y cron && sudo systemctl enable --now cron`
  - Oracle Linux / RHEL: `sudo dnf install -y cronie && sudo systemctl enable --now crond`

Themes render on whichever machine runs the Antigravity UI. If you connect to a headless VPS over SSH from your laptop, install the theme on the laptop.

## Adding a new theme

Place a new plugin directory inside `plugins/` and push to GitHub. Both installers detect new folders automatically:

```text
plugins/
├── midnight-yatai/
└── <theme-id>/
    ├── plugin.json
    ├── themes/<theme-id>.json
    └── assets/
```

See [docs/AUTHORING.md](docs/AUTHORING.md) for manifest fields, WCAG targets, wallpaper encoding settings, and the 64-character MCP tool naming limit.
