# Midnight Yatai

Obsidian-midnight Japanese dark theme plugin for **Antigravity** — not pure black (`#070E15` background, `#050A10` sidebar, `#0C1722` card, `#EEDB8B` moonlight pale-gold accents, `#84C0E3` starry ice-blue code highlights) featuring **4 iconic animated HD pixel-art scenes** and a lightweight **built-in UI control panel** (Windows Task Scheduler + Linux/macOS `crontab`).

## Included Scenes (960×540 Seamless Animated WebP, ~4.2 MiB total)

| Preset | Scene | Highlights & Subtle Motion |
| :--- | :--- | :--- |
| **Midnight Yatai** | Auto-rotating | Cycles through all 4 scenes using your OS scheduler (0 MB idle RAM) |
| **Midnight Kyoto** | Gion / Sannenzaka | Yasaka Pagoda, glowing *chochin* lanterns, drifting *yozakura* petals & fireflies |
| **Midnight Ginzan** | Ginzan Onsen | Snowy *ryokan* inns, arched bridge, falling pixel snow & thermal steam |
| **Midnight Fuji** | Chureito & Mt. Fuji | Vermilion Torii, stone *toro* lanterns, lake ripple, fireflies & shooting star |
| **Midnight Shinjuku** | Omoide Yokocho | Lantern-lit food alley, warm glow pulse, diagonal drizzle & wet pavement shimmer |

Every Chat scene pairs with `assets/chat-column-scrim.svg` so the central reading column stays dark and crisp for comfortable code readability.

## Requirements

- **Node.js >= 18** (for the MCP control panel and cross-platform rotator script)
- **Windows:** built-in Task Scheduler (`schtasks.exe`) & `wscript.exe` (zero console flash)
- **Linux (e.g. Oracle Cloud VPS) / macOS:** `cron` (`crontab` command)

> Note: Themes and wallpapers render on whichever machine runs the Antigravity desktop UI. For headless SSH-only Linux servers, install the plugin on your local desktop machine instead.

## Installation

### Linux (Oracle Cloud VPS / Ubuntu / Oracle Linux) & macOS

```bash
mkdir -p ~/.gemini/config/plugins
git clone <your-repo-url> ~/.gemini/config/plugins/midnight-yatai
```

Ensure `cron` is installed and running if you want auto-rotation on Linux:
- Ubuntu/Debian: `sudo apt install -y cron && sudo systemctl enable --now cron`
- Oracle Linux/RHEL: `sudo dnf install -y cronie && sudo systemctl enable --now crond`

### Windows (PowerShell)

```powershell
git clone <your-repo-url> "$env:USERPROFILE\.gemini\config\plugins\midnight-yatai"
```

## Usage

1. Open **Plugins → Midnight Yatai** (or **Settings > Appearance > Preset**) and click **Apply** on **Midnight Yatai** (or pick any fixed preset to lock one scene).
2. Open the **Midnight Yatai** control panel from:
   - the **left sidebar** (full-page view), or
   - the **`+` menu** in the right side pane, or
   - the plugin overview's **Suggested Prompts**.
3. Toggle **Auto-Rotate** ON/OFF, pick an interval (`5m` / `10m` / `15m` / `30m` / `60m`), switch scenes immediately, or remove the schedule — **no terminal commands needed**.

*(If you just cloned or updated the plugin while Antigravity is running, restart the app or restart `midnight-yatai_midnight-yatai-controls` under **MCP Servers** so the control panel appears.)*

## Updating

Because auto-rotation updates `themes/midnight-yatai.json` in place, reset that file before pulling:

```bash
git -C ~/.gemini/config/plugins/midnight-yatai checkout -- themes/midnight-yatai.json
git -C ~/.gemini/config/plugins/midnight-yatai pull
```
