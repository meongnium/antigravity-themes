# antigravity-themes

Koleksi tema dark mode, wallpaper pixel-art animasi ringan, dan panel kontrol UI untuk **Antigravity** — **satu repo untuk semua tema** (Windows, Linux / Oracle Cloud VPS, dan macOS).

---

## Install Cepat (1 Baris)

### Linux (Oracle Cloud VPS / Ubuntu / macOS)

Install **semua tema**:
```bash
curl -fsSL https://raw.githubusercontent.com/meongnium/antigravity-themes/main/install.sh | bash
```

Atau install **tema tertentu saja** (misal `midnight-yatai`):
```bash
curl -fsSL https://raw.githubusercontent.com/meongnium/antigravity-themes/main/install.sh | bash -s midnight-yatai
```

### Windows (PowerShell)

Install **semua tema**:
```powershell
irm https://raw.githubusercontent.com/meongnium/antigravity-themes/main/install.ps1 | iex
```

Kalau sudah clone repo-nya, bisa pilih satu tema:
```powershell
.\install.ps1 -Theme midnight-yatai
```

---

## Daftar Tema

| Folder (`plugins/`) | Nama Tema | Deskripsi | Scene / Preset |
| :--- | :--- | :--- | :--- |
| `midnight-yatai` | **Midnight Yatai** | Dark obsidian-midnight (`#070E15`, bukan pure hitam) dengan tombol pale-gold (`#EEDB8B`) & teks ice-blue (`#84C0E3`) + 4 wallpaper malam Jepang **Living 5fps** + **Eco Mode** (`0%` CPU/GPU di Chat) + scrim baca code | **Auto-Rotate** (`Midnight Yatai`) + preset statis: `Midnight Kyoto`, `Midnight Ginzan`, `Midnight Fuji`, `Midnight Shinjuku` |

> Mau lihat daftar tema dari terminal? Jalankan `./install.sh --list` atau `.\install.ps1 -List`.

---

## Shortcut & Cara Pakai

- **Pasang / ganti preset tema:**
  - `Settings` → `Appearance` → `Preset` → pilih **Midnight Yatai** (atau salah satu preset statis).
  - Atau lewat tab **Plugins** → **Midnight Yatai** → klik **Apply**.
- **Buka Panel Kontrol (tanpa terminal):**
  - **Sidebar kiri** → klik **Midnight Yatai** (*full-page*), **atau**
  - **Tombol `+` di side pane kanan** → pilih **Midnight Yatai**.
- Di dalam panel kontrol, kamu bisa:
  - Toggle **Auto-Rotate ON / OFF** (0 MB RAM saat idle — pakai Task Scheduler di Windows / `crontab` di Linux).
  - Toggle **Eco Mode (Static Chat)** (`0%` CPU/GPU upload di Chat dengan gambar statis `q85` super tajam, sementara Home tetap hidup animasi 5fps).
  - Pilih interval rotasi: `5m` · `10m` · `15m` · `30m` · `60m`.
  - Klik kartu **Kyoto / Ginzan / Fuji / Shinjuku** untuk langsung ganti wallpaper, atau klik **Next Scene →**.
  - Klik **Remove Schedule** kalau mau menghapus jadwal otomatis.

*(Kalau baru install / update saat Antigravity sedang jalan, restart aplikasi sekali atau klik Restart pada server MCP di tab Plugins supaya panel kontrol langsung muncul.)*

---

## Syarat di Oracle Cloud Linux VPS

Untuk tema & wallpaper saja tidak butuh apa-apa. Kalau mau **auto-rotate & panel kontrol** aktif:
- **Node.js >= 18**
- **Cron aktif:**
  - Ubuntu / Debian: `sudo apt install -y cron && sudo systemctl enable --now cron`
  - Oracle Linux / RHEL: `sudo dnf install -y cronie && sudo systemctl enable --now crond`

> Catatan: Tema & wallpaper tampil di mesin yang menjalankan UI/desktop Antigravity. Untuk VPS Linux headless (akses via SSH dari laptop), cukup install di laptop kamu.

---

## Update Tema

Cukup jalankan ulang perintah **Install Cepat (1 Baris)** di atas — installer otomatis menimpa folder tema dengan versi terbaru.

---

## Tambah Tema Baru di Repo Ini

Tidak perlu buat repo baru per tema — cukup taruh folder plugin tema baru di `plugins/`:

```text
plugins/
├── midnight-yatai/
└── <nama-tema-baru>/
    ├── plugin.json
    ├── themes/<id>.json
    └── assets/
```

Push ke GitHub, dan `install.sh` / `install.ps1` otomatis mengenali & memasang tema barunya.
