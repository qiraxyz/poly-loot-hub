# poly-loot-hub — kaw0ru FREE (refactored)

Refactor dari hasil deobfuscate `kaw0ru_free.lua`. Source yang tadinya satu file
±6.000 baris dipecah menjadi modul-modul kecil, ditambah **library loader** dan
**build script** yang menyatukannya kembali menjadi satu payload.

> Script ini adalah cheat/exploit Roblox. Repo ini hanya berisi hasil analisis
> statis + refactor; tidak dijalankan di Roblox. Pemakaian melanggar ToS Roblox
> dan berisiko ban.

## Struktur

```
lib/loader.lua              library loader (fetch, cache, retry, compose, run)
lib/ObsidianOld.luau        library menu Obsidian (dipakai varian Obsidian)
src/loader_entry.lua        entrypoint loader: ambil payload lalu jalankan
src/manifest.json           urutan modul untuk build WindUI
src/manifest_obsidian.json  urutan modul untuk build Obsidian
src/payload/*.lua           modul payload (21 file, tiap file valid Lua)
tools/build.py              gabungkan modul -> dist/*.lua (single file)
dist/kaworu_free_payload.lua    payload WindUI jadi satu code
dist/kaworu_free_loader.lua     loader satu file (ambil payload via URL)
dist/kaworu_free_all_in_one.lua loader + payload WindUI tertanam
dist/kaworu_free_obsidian.lua   payload varian Obsidian jadi satu code
dist/kaworu_free_obsidian_all_in_one.lua loader + payload Obsidian tertanam
```

## Urutan modul

| # | Modul | Isi |
|---|-------|-----|
| 00 | `00_bootstrap` / `00_bootstrap_obsidian` | fetch WindUI, atau fetch Obsidian + patch `Notify`/theme |
| 10 | `10_services` | service, LocalPlayer, Camera |
| 20 | `20_hud` | HUD AFK/FPS + anti-idle |
| 30 | `30_remote` | remote `WeaponAttack` |
| 40 | `40_config` | default config + save/load |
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
| 95 | `95_window` / `95_window_obsidian` | window WindUI, atau window Obsidian + adapter kompatibel |
| 96 | `96_tab_api` | helper tab/section |
| 97 | `97_tabs` | isi semua tab + watcher |
| 99 | `99_finalize` | init sesi + restore config |

Semua modul **compile bersih satu per satu** (`load()` OK). Saat runtime mereka
berbagi satu chunk, jadi modul awal mendefinisikan local yang dipakai modul
berikutnya — sama seperti source aslinya, hanya dipisah per file.

`97_tabs.lua` tetap besar (≈1.400 baris) karena di source asli memang **satu
fungsi** (`Z.fold`) yang membangun seluruh isi tab. Memecahnya lagi butuh
refactor semantik (memindahkan closure/upvalue), bukan sekadar potong file.

## Build

```powershell
python tools/build.py
```

Menghasilkan lima file di `dist/`:

| File | Ukuran | Keterangan |
|------|--------|------------|
| `kaworu_free_payload.lua` | ±181 KB | seluruh payload WindUI dalam satu file |
| `kaworu_free_loader.lua` | ±5.5 KB | loader yang mengunduh payload |
| `kaworu_free_all_in_one.lua` | ±186 KB | loader + payload WindUI tertanam |
| `kaworu_free_obsidian.lua` | ±198 KB | seluruh payload varian Obsidian dalam satu file |
| `kaworu_free_obsidian_all_in_one.lua` | ±203 KB | loader + payload Obsidian tertanam |

## Varian menu Obsidian

Payload WindUI lama tetap tersedia. Varian baru memakai
`lib/ObsidianOld.luau` untuk window, tab, section, dan seluruh kontrol, tetapi
isi tab di `97_tabs.lua` tidak ditulis ulang: `95_window_obsidian.lua` adalah
adapter yang memetakan API WindUI ke Obsidian.

| WindUI (dipakai `97_tabs.lua`) | Adapter Obsidian |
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
- `option:Set(value, false)` versi WindUI dipetakan ke `SetValue` Obsidian
  tanpa memicu callback (dipakai saat reset/restore config).
- Winter theme di `93_pumpkin_dungeon.lua` tetap jalan lewat patch
  `AddTheme`/`SetTheme` -> `Library.Scheme` di `00_bootstrap_obsidian.lua`.

Library Obsidian diambil saat runtime dari
`https://raw.githubusercontent.com/qiraxyz/poly-loot-hub/main/lib/ObsidianOld.luau`
(bisa dioverride dengan `getgenv().KAWORU_OBSIDIAN_URL`). Ikon tab/section
memakai Lucide yang diunduh library tersebut; tanpa koneksi ikon saja yang
hilang, menu tetap tampil.

Build varian Obsidian:

```powershell
python tools/build.py
# hasil: dist/kaworu_free_obsidian.lua
```

Pemakaian:

```lua
loadstring(game:HttpGet("https://host/kaworu_free_obsidian.lua"))()
-- atau tanpa loader tambahan:
loadstring(game:HttpGet("https://host/kaworu_free_obsidian_all_in_one.lua"))()
```

## Pakai loader

Loader satu file (payload diambil dari URL):

```lua
-- default: raw.githubusercontent.com/.../kaw0ru_free.lua
loadstring(game:HttpGet("https://host/kaworu_free_loader.lua"))()

-- override payload sebelum load:
getgenv().KAWORU_PAYLOAD_URL = "https://host/kaworu_free_payload.lua"
loadstring(game:HttpGet("https://host/kaworu_free_loader.lua"))()
```

Atau langsung pakai payload satu file (tanpa loader):

```lua
loadstring(game:HttpGet("https://host/kaworu_free_payload.lua"))()
```

## Loader API (`lib/loader.lua`)

```lua
local Loader = loadstring(game:HttpGet(".../lib/loader.lua"))()
local L = Loader.new({ name = "kaworu", retries = 3 })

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
- Loader diuji dengan mock `game:HttpGet` + `getgenv` -> berhasil fetch,
  compose, dan run payload.
- Tidak ada webhook/`PostAsync`/exfiltrasi; satu-satunya URL runtime adalah
  WindUI/Obsidian dan (opsional) lokasi payload.
