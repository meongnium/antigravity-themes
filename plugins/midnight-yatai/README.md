# Midnight Yatai

Obsidian-midnight Japanese dark theme plugin for **Antigravity** (`v3.0.0`). Uses `#070E15` background (off-black), `#050A10` sidebar, `#0C1722` cards, `#EEDB8B` pale-gold accents, and `#84C0E3` ice-blue code text. Ships with 8 animated 5fps pixel-art scenes, an Eco Mode for static Chat wallpapers, and an interactive Side Panel UI backed by native OS schedulers (Windows Task Scheduler and Linux/macOS `crontab`).

## Scenes (960x540 animated WebP @ 5fps + static q85 Eco Chat)

Total size across all 24 WebP files (8 scenes, 3 variants each): **6.41 MiB**. Only 1 scene is loaded in memory at a time.

| Preset | Scene | Visual details and motion |
| :--- | :--- | :--- |
| **Midnight Yatai** | Auto-rotating | Cycles through all 8 scenes via OS scheduler (`0 MB` idle RAM) |
| **Midnight Kyoto** | Gion / Sannenzaka | Yasaka Pagoda, glowing *chochin* lanterns, 3-depth *yozakura* petals, fireflies, shooting star |
| **Midnight Ginzan** | Ginzan Onsen | Snowy *ryokan* inns, arched bridge, 3-depth pixel snow, rising thermal steam |
| **Midnight Fuji** | Chureito & Mt. Fuji | Vermilion Torii, stone *toro* lanterns, lake ripple, fireflies, 2 shooting stars |
| **Midnight Shinjuku** | Omoide Yokocho | Lantern-lit food alley, 2-depth anime rain, puddle splashes, ramen steam |
| **Midnight Arashiyama** | Bamboo & Momiji | *Takegaki* bamboo grove, vermilion bridge, 3-depth autumn maple leaves, fireflies |
| **Midnight Hanabi** | Sumida Fireworks | *Yakatabune* lantern boats, Sumida bridge, blooming pixel *hanabi* fireworks, river ripples |
| **Midnight Kamakura** | Enoden Crossing | Seaside *fumikiri* crossing, alternating red flashers, moonlit ocean glints, shooting star |
| **Midnight Miyajima** | Floating O-Torii | Itsukushima four-legged Torii, *kairo* corridors, bobbing *toro nagashi* lanterns, fireflies |

Every Chat view pairs with `assets/chat-column-scrim.svg` (`#070E15` horizontal gradient `0 -> 0.48 -> 0.72`) so the center reading column stays high-contrast (`16.18:1` body text) while the scene remains visible along the margins.

## Usage

1. Open **Plugins > Midnight Yatai** (or **Settings > Appearance > Preset**) and click **Apply** on **Midnight Yatai** to enable rotation, or pick one of the 8 fixed presets to lock a single scene.
2. Open the control panel from **Side Panel > `Plugins >` > Midnight Yatai**, or from the **left sidebar**.
3. Toggle **Auto-Rotate Wallpaper**, toggle **Eco Mode (Static Chat)** for `0%` CPU/GPU upload in Chat, pick an interval (`5m`, `10m`, `15m`, `30m`, `60m`), or click any scene card to switch immediately.

## Performance and documentation

Full resource measurements, encoding flags, and architectural notes live in the [antigravity-themes](https://github.com/meongnium/antigravity-themes) repository under [docs/PERFORMANCE.md](https://github.com/meongnium/antigravity-themes/blob/main/docs/PERFORMANCE.md).
