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
src/loader_entry.lua        entrypoint loader: ambil payload lalu jalankan
src/manifest.json           urutan modul untuk build
src/payload/*.lua           modul payload (19 file, tiap file valid Lua)
tools/build.py              gabungkan modul -> dist/*.lua (single file)
dist/kaworu_free_payload.lua    ← PAYLOAD JADI SATU CODE (semua modul inline)
dist/kaworu_free_loader.lua     loader satu file (ambil payload via URL)
dist/kaworu_free_all_in_one.lua loader + payload tertanam dalam satu file
```

## Urutan modul

| # | Modul | Isi |
|---|-------|-----|
| 00 | `00_bootstrap` | fetch WindUI + patch `Notify` |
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
| 95 | `95_window` | pembuatan window WindUI |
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

Menghasilkan tiga file di `dist/`:

| File | Ukuran | Keterangan |
|------|--------|------------|
| `kaworu_free_payload.lua` | ±181 KB | seluruh payload dalam satu file |
| `kaworu_free_loader.lua` | ±5.5 KB | loader yang mengunduh payload |
| `kaworu_free_all_in_one.lua` | ±186 KB | loader + payload tertanam |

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
  ketiga file `dist/` sudah dicek dengan `load()` (Lua 5.5) → semua valid.
- Loader diuji dengan mock `game:HttpGet` + `getgenv` → berhasil fetch,
  compose, dan run payload.
- Tidak ada webhook/`PostAsync`/exfiltrasi; satu-satunya URL runtime adalah
  WindUI dan (opsional) lokasi payload.
