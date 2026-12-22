# Adding a theme

`antigravity-themes` stores every theme plugin in `plugins/<theme-id>/`. You do not need a separate repository per theme. The installers (`install.sh` and `install.ps1`) scan `plugins/` automatically, so pushing a new folder makes it available to `--list` and single-theme installs right away.

## Directory layout

```text
plugins/<theme-id>/
├── plugin.json
├── README.md
├── themes/
│   └── <theme-id>.json
└── assets/
    ├── logo.svg
    ├── chat-column-scrim.svg
    └── scenes/
        └── 01-default/
            ├── home.webp
            ├── chat.webp
            └── chat-static.webp
```

Optional files for interactive control panels and scheduled rotation:

```text
plugins/<theme-id>/
├── mcp_config.json
├── mcp/
│   ├── server.mjs
│   └── control.html
└── scripts/
    ├── rotate-theme.mjs
    └── rotate-hidden.vbs
```

Keep plugins self-contained. Do not commit `node_modules/` into `plugins/<theme-id>/`. If your theme includes an MCP server, bundle it into a single `mcp/server.mjs` and inline the client UI into `mcp/control.html`.

## Manifest (`plugin.json`)

```json
{
  "name": "my-theme",
  "displayName": "My Theme",
  "description": "Short factual summary of the palette and wallpaper style.",
  "version": "1.0.0",
  "logo": "assets/logo.svg",
  "suggestedPrompts": [
    "Open the My Theme control panel"
  ]
}
```

## Theme definition (`themes/<theme-id>.json`)

All core `seeds` values should be opaque `#rrggbb` hex strings (alpha suffixes are fine for subtle borders and glows). Follow WCAG AA contrast targets against `background`:

- Body text (`foreground`), primary button text (`primaryForeground` on `primary`), and UI controls: `>= 4.5:1`.
- Syntax comments, secondary labels, and accent highlights: `>= 3:1`.

Minimal structure:

```json
{
  "id": "my-theme",
  "label": "My Theme",
  "mode": "dark",
  "seeds": {
    "background": "#070E15",
    "foreground": "#E2ECF2",
    "primary": "#EEDB8B",
    "primaryForeground": "#070E15",
    "codeForeground": "#84C0E3",
    "sidebar": "#050A10",
    "card": "#0C1722"
  },
  "syntax": {
    "comment": "#5F7E94",
    "string": "#82CA9F",
    "keyword": "#BA9FF0",
    "function": "#EEDB8B"
  },
  "wallpapers": {
    "home": {
      "src": "assets/scenes/01-default/home.webp",
      "rendering": "pixelated",
      "opacity": 0.98
    },
    "chat": {
      "src": "assets/scenes/01-default/chat.webp",
      "rendering": "pixelated",
      "opacity": 0.94
    },
    "chatColumn": {
      "src": "assets/chat-column-scrim.svg",
      "rendering": "auto",
      "opacity": 1
    }
  }
}
```

See [plugins/midnight-yatai/themes/midnight-kyoto.json](../plugins/midnight-yatai/themes/midnight-kyoto.json) for the full list of seed and syntax keys.

## Wallpaper guidelines

- Resolution and frame rate: `960x540` at `5fps` (`10` frames for a `2s` loop) keeps decode CPU low while preserving clean motion.
- WebP encoding flags: `method=4`, `quality=80`, `minimize_size=True`, and leave `allow_mixed` off. See [docs/PERFORMANCE.md](PERFORMANCE.md) for the measured decode penalty of `allow_mixed=True`.
- Static fallback: include a single-frame `quality=85` `chat-static.webp` if your theme supports an Eco Mode toggle.
- Readability scrim: pair `chat` wallpapers with a horizontal gradient SVG (`chatColumn`) that darkens the center reading band while leaving the side margins visible.

## Naming and portability rules

- Keep MCP tool names short. Antigravity namespaces tools as `mcp_<plugin>_<server>_<tool>` and enforces a 64-character maximum (`^[a-zA-Z0-9_-]{1,64}$`). Midnight Yatai uses server key `ui` and tool name `open_panel` (`mcp_midnight-yatai_ui_open_panel`, 32 characters).
- Write rotating theme JSON files in place using UTF-8 without BOM (`fs.writeFileSync`). Avoid write-then-rename (`fs.renameSync` / `Move-Item`), which can trigger a file-delete event in watchers and fall back to Default Dark.
- Avoid hardcoded user paths or OS-specific shells. Resolve plugin paths relative to `import.meta.url` or `WScript.ScriptFullName`.
- Keep `install.sh` line endings LF (`\n`).

## Testing locally

```bash
# Linux / macOS
./install.sh --list
./install.sh my-theme
```

```powershell
# Windows
.\install.ps1 -List
.\install.ps1 -Theme my-theme
```

Open **Settings > Appearance > Preset** (or **Plugins > My Theme > Apply**) in Antigravity to verify the palette, contrast, and wallpaper rendering.
