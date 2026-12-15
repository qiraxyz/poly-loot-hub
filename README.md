# poly-loot-hub — arveliohub (refactored)

Source satu file ±6.000 baris sudah dipecah menjadi modul-modul kecil, ditambah
**library loader** dan **build script** yang menyatukannya kembali menjadi satu
payload. Seluruh branding menu memakai nama **arveliohub** dan UI-nya memakai
**Obsidian** (varian WindUI sudah dihapus).

> Script ini adalah cheat/exploit Roblox. Repo ini hanya berisi hasil analisis
> statis + refactor; tidak dijalankan di Roblox. Pemakaian melanggar ToS Roblox
> dan berisiko ban.

## Struktur

```
lib/loader.lua              library loader (fetch, cache, retry, compose, run)
lib/ObsidianOld.luau        library menu Obsidian (satu-satunya UI)
src/loader_entry.lua        entrypoint loader: ambil payload lalu jalankan
src/manifest.json           urutan modul untuk build
src/payload/*.lua           modul payload (19 file, tiap file valid Lua)
tools/build.py              gabungkan modul -> dist/*.lua (single file)
dist/arveliohub_payload.lua    payload Obsidian jadi satu code
dist/arveliohub_loader.lua     loader satu file (ambil payload via URL)
dist/arveliohub_all_in_one.lua loader + payload tertanam
dist/arveliohub_obsidian.lua / arveliohub_obsidian_all_in_one.lua
                               alias kompatibilitas untuk dua file di atas
```

## Urutan modul

| # | Modul | Isi |
|---|-------|-----|
| 00 | `00_bootstrap_obsidian` | fetch Obsidian, patch `Notify`, palet hitam |
| 10 | `10_services` | service, LocalPlayer, Camera, registry kill-switch |
| 20 | `20_hud` | HUD AFK/FPS + anti-idle |
| 30 | `30_remote` | remote `WeaponAttack` |
| 40 | `40_config` | default config, named configs, autoload |
| 50 | `50_core` | state inti, proxy `getgenv`, helper notify/keybind |
| 60 | `60_collect` | item DB + auto collect |
| 70 | `70_farm_utils` | cek lock dungeon + noclip farm |
| 80 | `80_movement` | fly / speed / noclip / infinite jump |
| 85 | `85_farm_movement` | toggle fly/noclip saat farm |
| 90 | `90_vex` | auto kill Archmage Vex |
| 91 | `91_captain_blackpowder` | auto kill Captain Blackpowder |
| 92 | `92_dark_dungeon` | auto farm Dark Dungeon |
| 93 | `93_pumpkin_dungeon` | auto farm Pumpkin (Halloween) |
| 94 | `94_dungeon_retry` | listener hasil dungeon / auto repeat |
| 95 | `95_window_obsidian` | window Obsidian + adapter API ala WindUI |
| 96 | `96_tab_api` | helper tab/section |
| 97 | `97_tabs` | isi semua tab, watcher, dan config manager |
| 99 | `99_finalize` | restore fitur, auto execute, kill script |

Semua modul **compile bersih satu per satu** (`load()` OK). Saat runtime mereka
berbagi satu chunk, jadi modul awal mendefinisikan local yang dipakai modul
berikutnya — sama seperti source aslinya, hanya dipisah per file.

`97_tabs.lua` tetap besar (≈1.500 baris) karena di source asli memang **satu
fungsi** (`Z.fold`) yang membangun seluruh isi tab. Memecahnya lagi butuh
refactor semantik (memindahkan closure/upvalue), bukan sekadar potong file.

## Build

```powershell
python tools/build.py
```

Menghasilkan lima file di `dist/`:

| File | Ukuran | Keterangan |
|------|--------|------------|
| `arveliohub_payload.lua` | ±198 KB | seluruh payload Obsidian dalam satu file |
| `arveliohub_loader.lua` | ±5.7 KB | loader yang mengunduh payload |
| `arveliohub_all_in_one.lua` | ±203 KB | loader + payload tertanam |
| `arveliohub_obsidian.lua` | ±198 KB | alias payload utama |
| `arveliohub_obsidian_all_in_one.lua` | ±203 KB | alias all-in-one |

Build script menulis ulang kelima output di `dist/` pada setiap build.

## Adapter Obsidian

Isi tab di `97_tabs.lua` tidak ditulis ulang: `95_window_obsidian.lua` adalah
adapter yang memetakan API WindUI ke Obsidian.

| API yang dipakai `97_tabs.lua` | Adapter Obsidian |
|--------------------------------|------------------|
| `window:Section{...}:Tab{...}` | folder adapter -> `Window:AddTab` |
| `tab:Section{Title,Icon}` | `Tab:AddGroupbox` (kolom kiri/kanan bergantian) |
| `section:Group{}` | passthrough ke groupbox yang sama |
| `:Paragraph` | `AddLabel` (judul + deskripsi wrap) + baris gambar opsional |
| `:Toggle` / `:Slider` / `:Dropdown` / `:Input` | `AddToggle` / `AddSlider` / `AddDropdown` / `AddInput` |
| `:Button` | `AddButton{Text,Func}` |
| `:Space` | `AddDivider` |
| `:Keybind` | `AddLabel():AddKeyPicker` (`ChangedCallback` -> nama key) |
| `:Colorpicker` | `AddLabel():AddColorPicker` |
| `:Notify` | `Library:Notify` |
| `dd:SetToggleKey(Enum)` | `Library.ToggleKeybind = Enum` |

Detail penting:

- Dropdown multi milik Obsidian mengembalikan `{ [value] = true }`; adapter
  mengubahnya menjadi array string agar callback di `97_tabs.lua` tetap benar.
- Tab Obsidian tidak punya `.Selected`; adapter menghitungnya dari
  `Library.ActiveTab`, sehingga lazy-tab tetap bekerja.
- `option:Set(value, false)` dipetakan ke `SetValue` Obsidian tanpa memicu
  callback (dipakai saat refresh daftar config).

## Config manager

Tab **Settings → Configurations** berisi:

- **Create / save current settings** — simpan seluruh nilai setting ke config
  bernama.
- **Select config** — dropdown daftar config yang tersimpan.
- **Load selected config** — terapkan nilai config ke sesi sekarang dan
  hidupkan/matikan fitur sesuai isinya.
- **Overwrite selected config** — timpa config yang sudah ada dengan setting
  saat ini.
- **Delete selected config** — hapus file config (sekaligus membersihkan
  autoload jika menunjuk ke config itu).
- **Set selected as autoload** / **Clear autoload** — pilih config yang
  diterapkan otomatis setiap script dijalankan.
- **Refresh config list** — pindai ulang folder config.

Penyimpanan:

```
kw_free/configs/<nama>.json   snapshot semua key setting
kw_free/autoload.txt          nama config yang di-autoload
kw_free/config.json           config lama (tetap dibaca untuk kompatibilitas)
```

Saat script start, urutannya: default → `config.json` → config autoload. Jadi
setelah rejoin/teleport, setting langsung kembali tanpa diatur manual.

## Auto execute, auto hide, dan kill

- **Auto execute after teleport** memakai `queue_on_teleport` (fallback:
  `queueonteleport` / `syn.queue_on_teleport`) untuk menjalankan ulang payload di
  server berikutnya. Karena config autoload sudah tersimpan, setting ikut pulih.
- **Script URL** opsional. Kosongkan untuk memakai URL payload default; loader
  juga mengisi `getgenv().ARVELIOHUB_SELF_URL` supaya URL asal terdeteksi.
- **Hide menu on load** (default aktif) membuat menu selalu mulai tertutup;
  Obsidian dipanggil dengan `AutoShow = false`.
- **Kill Script** menghentikan seluruh fitur, membatalkan task/connection yang
  dilacak, meng-unload Obsidian, menghapus HUD/keybind widget, dan membersihkan
  antrean auto execute.

## Tema dan performa

- **Background hitam**: `00_bootstrap_obsidian.lua` menulis `Library.Scheme`
  langsung — `BackgroundColor = (0,0,0)`, `MainColor = (18,18,18)`,
  `OutlineColor = (45,45,45)`, `FontColor` terang.
- **Accent berwarna**: `AccentColor = (125,85,255)` dipakai untuk toggle aktif,
  slider, tombol, dan highlight.
- **Tanpa snow/winter**: seluruh hook overlay snow, frost, cursor sparkle, dan
  palet winter sudah dihapus dari payload. Tidak ada lagi `Heartbeat` loop yang
  membuat/menganimasikan part salju.
- **Tanpa WindUI**: menu tidak lagi mengunduh library eksternal WindUI; hanya
  Obsidian yang dipakai.
- **Lazy tabs**: tab berat baru dibangun saat pertama kali dibuka. Interval
  polling lazy tab 0.5 detik agar idle cost kecil.
- **Kill switch ringan**: task dan connection hanya didaftarkan, tidak menambah
  loop baru.

Library Obsidian diambil saat runtime dari
`https://raw.githubusercontent.com/qiraxyz/poly-loot-hub/main/lib/ObsidianOld.luau`
(bisa dioverride dengan `getgenv().ARVELIOHUB_OBSIDIAN_URL`). Ikon tab/section
memakai Lucide yang diunduh library tersebut; tanpa koneksi ikon saja yang
hilang, menu tetap tampil.

## Pakai loader

```lua
-- default: raw.githubusercontent.com/qiraxyz/poly-loot-hub/main/dist/arveliohub_payload.lua
loadstring(game:HttpGet("https://host/arveliohub_loader.lua"))()

-- override payload sebelum load:
getgenv().ARVELIOHUB_PAYLOAD_URL = "https://host/arveliohub_payload.lua"
loadstring(game:HttpGet("https://host/arveliohub_loader.lua"))()
```

Atau langsung pakai payload satu file (tanpa loader):

```lua
loadstring(game:HttpGet("https://host/arveliohub_payload.lua"))()
```

## Loader API (`lib/loader.lua`)

```lua
local Loader = loadstring(game:HttpGet(".../lib/loader.lua"))()
local L = Loader.new({ name = "arveliohub", retries = 3 })

L:add("a", "local x = 1")                 -- modul inline
L:addRemote("b", "https://host/b.lua")    -- modul dari URL (cache + retry)
L:addFile("c", "local/c.lua")             -- modul dari file lokal (readfile)

local source = L:compose()                -- semua modul -> satu string Lua
L:run(source)                             -- compile + jalankan
-- atau untuk payload remote:
local R = Loader.new({ url = "https://host/payload.lua" })
R:load()
```

Fitur loader: `add`, `addFile`, `addRemote`, `fetch` (cache + retry),
`compose` (gabung jadi satu source), `run` (compile + execute), `load`
(remote atau hasil compose), environment `getgenv()` otomatis, dan error
berprefix `[nama-loader]`.

## Verifikasi

- Setiap `src/payload/*.lua`, `lib/loader.lua`, `src/loader_entry.lua`, dan
  kelima file `dist/` sudah dicek dengan `load()` (Lua 5.5) -> semua valid.
- Config manager diuji runtime: create/save, list, load, autoload, apply, dan
  delete (termasuk pembersihan autoload).
- Adapter Obsidian diuji dengan mock library: tab, section, group, toggle,
  slider, dropdown single/multi, input, button, keybind, colorpicker,
  paragraph, notify, `SetToggleKey`, `Size`, dan lazy stub.
- Tidak ada webhook/`PostAsync`/exfiltrasi; satu-satunya URL runtime adalah
  library Obsidian dan (opsional) lokasi payload.
