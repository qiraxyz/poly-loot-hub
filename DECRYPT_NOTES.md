# kaw0ru FREE — hasil deobfuscate

Sumber: `https://raw.githubusercontent.com/cosxdeced-bot/kaw0rufree/refs/heads/main/kaw0ru_free.lua`
(499.167 byte, 1 baris)

## Apa ini sebenarnya?

Script ini **bukan** program terenkripsi/VM penuh. Isinya adalah source Lua
yang di-obfuscate dengan gaya "Luraph" sederhana:

1. **Tabel string terenkripsi** (`local Dd={...}`) berisi ~8.216 string,
   di-encode dengan dua skema:
   - prefix `v` → base64 dengan alfabet custom,
   - prefix `W` → base85 (5 char = 4 byte) dengan alfabet custom.
2. **Enkripsi lapis kedua** per-string: XOR/aditif berantai memakai
   keystream pseudo-random yang di-seed dari sebuah angka besar (key),
   lalu di-substitusi lewat tabel permutasi.
3. Setelah semua string dibuka, sisanya adalah **Lua biasa yang diminify**
   (nama variabel jadi 1 huruf), bukan VM bytecode.

Jadi "decrypt" = membuka 2 lapis string di atas, lalu menaruh string aslinya
kembali ke source.

## Cara saya membukanya

- Decoder lapis 1 (base64/base85 custom) dijalankan apa adanya.
- Decoder lapis 2 (`Vd`/`Xd`) dieksekusi lewat interpreter Lua, lalu semua
  pemanggilan `Xd[Vd(Md(...),key)]` (ada **8.415** buah) diganti dengan
  string hasil decode (di-wrap `(...)` supaya tetap valid saat dipakai
  sebagai `"str":method()`).
- Hasil: 8.415/8.415 string berhasil dibuka dan menghasilkan identifier
  Roblox yang valid (tidak ada sisa sampah), lalu output diparse ulang
  dengan `load()` → **valid**.

## Temuan penting

- **Satu-satunya URL eksternal** yang dipanggil:
  `https://github.com/Footagesus/WindUI/releases/latest/download/main.lua`
  (library UI WindUI, di-load pakai `loadstring(game:HttpGet(...))`).
- **Tidak ada** webhook Discord, `PostAsync`, `syn.request`, `http_request`,
  atau pengiriman data ke server lain.
- File lokal yang dipakai hanya untuk konfigurasi/dump:
  - `kw_free/config.json` (save/load setting, via `writefile`/`readfile`)
  - `kw_free/vexdump.txt` (dump inventory, juga di-`setclipboard`)
- Memakai `getgenv()` untuk share fungsi `Notify`, `identifyexecutor`,
  `syn.protect_gui`, `gethui()` — normal untuk script executor Roblox.
- Ada HUD AFK + FPS overlay (`kw_hud`) dan anti-idle (VirtualUser).
- Fitur berjalan dengan hook ke remote `Weapon_Engine.Remotes.WeaponAttack`
  dan event `MageRift`.

## Ringkasan fitur (dari string "This is the FREE version of kaw0ru")

- Combat: Auto Attack (radius, match weapon speed), Auto Cast Q, Anti Knockback
- Movement: Fly, Speed
- Other: Infinite Jump, Noclip, Auto Loot, loot stats
- Collect: Auto Collect dengan filter item
- Heroes: auto kill Archmage Vex & Captain Blackpowder
- Dungeon Pumpkin (Halloween): auto farm
- Dungeon Dark: auto farm (auto repeat, Effigy)
- Settings: menu key, notifikasi, keybind widget, save/reset config

Fitur full version (tidak ada di file ini): Boss Farm, World Farm, Fishing,
Auto Heal, Staff Watch, Server Search.

## File hasil

| File | Keterangan |
|---|---|
| `kaworu_free_original.lua` | file asli (masih ter-obfuscate) |
| `kaworu_free_deobfuscated.lua` | source valid, semua string sudah didecrypt (1 baris) |
| `kaworu_free_deobfuscated_pretty.lua` | versi yang dipecah per-baris biar mudah dibaca |
| `kaworu_free_strings.txt` | daftar semua string hasil decrypt |

## Refactor (non-monolith + loader)

Source hasil decrypt dipecah menjadi 19 modul di `src/payload/`, ditambah
library `lib/loader.lua` dan build script `tools/build.py`. Build menghasilkan
payload satu file di `dist/kaworu_free_payload.lua`, loader satu file
`dist/kaworu_free_loader.lua`, dan versi gabungan
`dist/kaworu_free_all_in_one.lua`.

Detail struktur, urutan modul, API loader, dan cara build ada di
[`README.md`](README.md).

Catatan: ini script cheat/exploit untuk game Roblox. Saya hanya melakukan
deobfuscate statis (tidak menjalankannya di Roblox). Pemakaian script seperti
ini melanggar ToS Roblox dan berisiko ban — gunakan dengan risiko sendiri.
