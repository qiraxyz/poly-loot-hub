# poly-loot-hub — arveliohub

Modular refactored Roblox script built on **Obsidian UI** (`lib/ObsidianOld.luau`), compiled into single-file distributions via `tools/build.py`.

> **Disclaimer:** This repository contains static analysis, refactoring, and build tooling only. Usage in Roblox violates Roblox Terms of Service and carries account ban risk.

---

## Repository Structure

```text
lib/
  loader.lua                          Loader library (fetch, cache, retry, compose, run)
  ObsidianOld.luau                    Obsidian UI library (sole UI dependency)
src/
  loader_entry.lua                    Loader entrypoint (creates loading screen, fetches & runs payload)
  manifest.json                       Ordered module manifest (24 modules)
  payload/*.lua                       Modular payload sources (each valid Lua 5.1/Luau)
tools/
  build.py                            Bundles src/payload/*.lua + loader into dist/*.lua
  obfuscate.py                        High-level build-time obfuscator (2 layers: LZSS + stream cipher + Base64 chunks + checksum)
dist/
  arveliohub_payload.lua              Self-contained Obsidian payload, obfuscated (~215 KB)
  arveliohub_loader.lua               Single-file remote loader, obfuscated (~11 KB)
  arveliohub_all_in_one.lua           Loader + embedded payload, obfuscated (~218 KB)
  arveliohub_obsidian.lua             Compatibility alias for arveliohub_payload.lua
  arveliohub_obsidian_all_in_one.lua  Compatibility alias for arveliohub_all_in_one.lua
docs/
  AUDIT.md                            Full documentation & codebase audit report
```

---

## Module Pipeline (`src/manifest.json`)

All modules compile standalone (`load()` OK) and share one chunk at runtime:

| # | Module | Responsibility |
|---|--------|----------------|
| 00 | `00_bootstrap_obsidian` | Fetches `ObsidianOld.luau`, patches `Notify` (`Force` support), applies black/red palette (`DC3232`), creates fallback `arveliohub_loading` UI (`ARVELIOHUB_VERSION`, default `v1.0.0`). |
| 10 | `10_services` | Roblox services, `LocalPlayer`, `Camera`, and `KILL` registry (`KILL.track`, `KILL.spawn`, `KILL.kill`). |
| 20 | `20_hud` | Optional AFK/FPS HUD overlay and anti-idle hook. |
| 30 | `30_remote` | `WeaponAttack` remote resolver. |
| 40 | `40_config` | Disabled-by-default config table `D`, named configs (`kw_free/configs/<name>.json`), and autoload marker (`kw_free/autoload.txt`). Auto `config.json` persistence is disabled. |
| 50 | `50_core` | Core state, `getgenv` proxy, range check `P(f)`, Auto Attack `L(c)` (`Z.AtkInit(c)`), notify/keybind helpers. |
| 55 | `55_perf` | Misc Performance Mode (`Z.PerfMode`) and Boost FPS (`Z.FpsBoost`) with full restore on disable/unload/kill. |
| 56 | `56_auto_equip` | Misc Auto Equip Weapon (`Z.AutoEquipWeapon`), re-equipping `WeaponId` tools via `Inventory_Engine.Remotes.EquipRequest` + `Humanoid:EquipTool` fallback. |
| 57 | `57_fix_stuck` | Misc Fix Stuck button/keybind (`Z.FixStuck`) and Auto Fix Stuck monitor (`Z.AutoFixStuck`): clears motion, unseats, and moves the character to the nearest open spot; auto-detects blocked movement. |
| 58 | `58_auto_consume` | Inventory Auto Heal (`Z.AutoHeal`) and Auto Item (`Z.AutoItem`): discovers healing/consumable items from known IDs plus `Inventory_Engine.Modules.ItemRegistry`, reads inventory from `Data_Client.PlayerData` / Backpack tools / hotbar, equips via `EquipRequest`/`HotbarBindRequest` and activates the tool to consume. |
| 60 | `60_collect` | Item database and Auto Collect. |
| 70 | `70_farm_utils` | Dungeon lock checks, farm noclip (`K.farmNoclip`), event-driven Anti Knockback (`ChildAdded`), red-hitbox Auto Dodge (`Z.AutoDodge`, `Z.DodgeStep`), Magnet Auto Farm (`Z.MagnetFarm`, `Z.MagnetStep`), Inf Jump, and Noclip. |
| 80 | `80_movement` | Fly (`BodyGyro` + `BodyVelocity`), Speed, and movement step hooks. |
| 85 | `85_farm_movement` | Farm fly/noclip coordination. |
| 90 | `90_vex` | Auto kill Archmage Vex. |
| 91 | `91_captain_blackpowder` | Auto kill Captain Blackpowder (`AutoAttackSync` combo loop). |
| 92 | `92_dark_dungeon` | Dark Dungeon auto farm and shared target filter (`Z.CastFilter`, `Z.MagnetFilter`). |
| 93 | `93_dungeons` | Shared dungeon GUI/lobby helpers, Auto Continue/Again, and Multi-Dungeon Auto Farm (`Z.DungeonGeneral`). |
| 93b | `93b_dungeon_event` | Dungeon Event module: Yeti Boss (`Z.YetiBoss`), Yeti Peak (`The Grinch` ENTRANCE follow), and Christmas Dungeon (`Auto Path`, `Nutcracker King`). |
| 94 | `94_dungeon_retry` | Dungeon result listener and auto-repeat (`Dungeons_Engine`). |
| 95 | `95_window_obsidian` | WindUI-to-Obsidian adapter, `Z.SetAccent`, `AutoShow`, version footer. |
| 96 | `96_tab_api` | Tab and section helpers. |
| 97 | `97_tabs` | All UI tabs (`Home`, `Combat`, `Movement`, `Inventory`, `Collect`, `Dungeon`, `Dungeon Event`, `Heroes`, `Misc`, `Settings`), watchers, config manager UI, and Misc controls (Performance Mode, Boost FPS, Auto Equip Weapon, Fix Stuck, Auto Fix Stuck, plus migrated Infinite Jump, Noclip, Auto Loot, and Loot farmed stats). |
| 99 | `99_finalize` | `KeyWidget`, `InputBegan` keybinds, `Z.StopAll()`, `Z.Restore()`, destroys `ARVELIOHUB_LOAD_UI`, and `Z.Kill()`. |

---

## Build & Verification

```powershell
python tools/build.py
```

`tools/build.py` reads `src/manifest.json` using `latin-1` encoding and writes all 5 files in `dist/`. Every output is passed through `tools/obfuscate.py` (default 2 layers): LZSS compression, randomized stream-cipher encryption, reversed/shuffled Base64 chunks, runtime integrity checksum, and a randomized-identifier loader stub. The stub decrypts and executes via `loadstring` when available, otherwise falls back to `load`, so the obfuscated files run in Roblox executors and in Luau `loadstring`/`load` environments while staying Lua 5.1-compatible for static checks.

---

## Usage

### Remote Loader

```lua
-- Default payload: https://raw.githubusercontent.com/qiraxyz/poly-loot-hub/main/dist/arveliohub_payload.lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/qiraxyz/poly-loot-hub/main/dist/arveliohub_loader.lua"))()

-- Optional: override payload or Obsidian UI URL before loading
getgenv().ARVELIOHUB_PAYLOAD_URL = "https://host/arveliohub_payload.lua"
getgenv().ARVELIOHUB_OBSIDIAN_URL = "https://host/ObsidianOld.luau"
loadstring(game:HttpGet("https://raw.githubusercontent.com/qiraxyz/poly-loot-hub/main/dist/arveliohub_loader.lua"))()
```

### Direct Payload / All-in-One

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/qiraxyz/poly-loot-hub/main/dist/arveliohub_payload.lua"))()
-- or:
loadstring(game:HttpGet("https://raw.githubusercontent.com/qiraxyz/poly-loot-hub/main/dist/arveliohub_all_in_one.lua"))()
```

---

## Features & Defaults

All toggles, buttons, and keybinds default to disabled (`false` / `"None"`), except:
- `MenuBind = "Zero"` (`0` key toggles menu visibility)
- `LazyTabs = true` (internal optimization; heavy tabs build on first open)

### Startup & UI
- **Loading Screen (`arveliohub_loading`)**: Displayed in `CoreGui`/`gethui()` with `ARVELIOHUB_VERSION` (`v1.0.0`) during load, automatically destroyed after `Z.Restore()` completes.
- **Theme**: Pure-black background (`#000000` / `#121212`) with red default accent (`#DC3232`, `220, 50, 50`), customizable via **Settings → Menu → Accent Color**.
- **Keybinds Widget (`KeyWidget`)**: Disabled by default; toggleable in **Settings → Menu**.
- **Hide Menu on Load**: Disabled by default (`HideMenuOnLoad = false`). When enabled, starts menu closed and notifies with the toggle keybind (`0`).

### Combat
- **Auto Attack**: Range-checked attack loop (`Z.AtkInit`), sync combo support (`AutoAttackSync`).
- **Auto Cast**: Ability Q auto-cast with `KILL.track` connection cleanup.
- **Anti Knockback**: Event-driven (`ChildAdded`) removal of knockback movers + `CustomPhysicalProperties` density.
- **Auto Dodge**: Watches `workspace.DescendantAdded` and `Mob`/`Combatant` parts (`Transparency < 0.95`) for red/telegraph hitboxes, auto-computes enemy + hitbox radius, and dashes behind the enemy's back (with left/right wall-raycast fallbacks).
- **Magnet Auto Farm**:
  - Target selection via `Z.MagnetFilter` (shared `CastPick` alias matching), ignoring `Workspace.RuntimeMounts`, with target-locking (`mfTarget`) and `GetPivot()` fallback for streamed-out parts.
  - Auto-enables `AutoDodge` and `AutoAttack`.
  - Configurable **Safe Distance** (`MagnetDist`, default `5` studs), **Search Radius** (`MagnetRadius`, `20`–`5000`, default `2000`), and **Move Speed** (`MagnetSpeed`, `15`–`40`, default `35`).
  - Uses `80_movement.lua` Fly physics (`BodyVelocity` + `BodyGyro` via `Z._farmFlyOn`/`Z._farmFlyOff` and `Z.MagnetStep`) with `K.farmNoclip("magnet", true)` so character passes through walls, stays airborne without falling, faces the target, and keeps client/server positions synchronized so `AutoAttack` hits register reliably. Also integrates `Z.DodgeStep` for smooth Fly-mode Auto Dodge dashes.

### Inventory
- **Auto Sell**: Select weapon/armor drops to sell, sell thresholds and free-slot triggers, and **Sell now**.
- **Auto Heal (`HealEnabled`, default `false`)**: Auto-consumes healing consumables when HP falls to **Heal at HP %** (`HealStart`, default `50`) and keeps consuming until HP reaches **Heal until HP %** (`HealStop`, default `90`). Healing items are detected from known consumables (Health Potion, Apple, Golden Apple, Milk, Egg, Coconut) plus `Inventory_Engine.Modules.ItemRegistry` heal metadata; optional multi-select filter `HealFood` (empty = all healing items). Uses the existing `HealBind` keybind (default `"None"`) and restores the previously held weapon after consuming.
- **Auto Item (`AutoItemEnabled`, default `false`)**: Auto-consumes selected consumable items (Health Potion, Apple, Golden Apple, Milk, Egg, Coconut, Invincibility Potion and any registry consumables) on a **Use every (sec)** interval (`AutoItemDelay`, default `5`, range `1`–`60`). Optional multi-select filter `AutoItemList` (empty = all consumables); healing items are skipped while Auto Heal is enabled unless selected explicitly. Keybind `AutoItemBind` defaults to `"None"`.
- **How items are consumed**: `58_auto_consume.lua` reads inventory serials from `Data_Client.PlayerData`, matches Backpack/Character `Tool` instances (`InventorySerial`, `ItemId`, `IsConsumableTool`), fires `Inventory_Engine.Remotes.EquipRequest(serial)` (with `Humanoid:EquipTool` fallback), binds via `Inventory_Engine.Remotes.HotbarBindRequest` when needed, then calls `Tool:Activate()` and waits for `IsDrinking` to finish. Both features save in named configs and restore via `Z.Restore()`.

### Dungeons & Dungeon Event
- **Dungeon Pumpkin (Halloween)** has been disabled and removed from the UI and module pipeline.
- **Dungeon (`92_dark_dungeon`, `93_dungeons`)**:
  - **Multi-Dungeon Auto Farm (`DGEnabled`)**: Supports standard dungeons (`Auto (Any)`, `Dark Dungeon`, `Dracula Castle`, `Sand Temple`, `Inferno`, `Jungle / Cobra`), with boss prioritization, Fly physics + noclip, lobby auto-join, Auto Continue (`RewardScreen.Main.Footer.Continue`), and Auto Again (`DungeonHud.Result.Again` + `Dungeons_Engine`).
  - **Dark Dungeon (`DKEnabled`)**: Specialized Dark Dungeon farm with per-mob heights, Voodoo Effigy auto-break, room unlock auto-advance, and exit wall flight.
- **Dungeon Event (`93b_dungeon_event`)**:
  - **Yeti Boss Auto Farm (`DEYetiEnabled`)**: Targets Yeti Boss, The Grinch, Yule Mammoth, Nutcracker King, and event bosses anywhere in range.
  - **Event Dungeon Farm (`DEEnabled`)**: Supports **Yeti Peak** (entrance flight, `The Grinch` `ENTRANCE` follow, boss/mob farm) and **Christmas** (`XmasDungeon_Chain` room pathing, `Yule Mammoth`, and `Nutcracker King` invulnerable safe-ground logic), plus lobby auto-join and Auto Continue/Again.

### Misc (above Settings)
- **Performance Mode (`PerfMode`, default `false`)**: Disables `Lighting.GlobalShadows`, sets `EnvironmentDiffuseScale` / `EnvironmentSpecularScale` / `ShadowSoftness` / `Terrain` water waves to `0`, and disables post-processing effects (`BlurEffect`, `BloomEffect`, `SunRaysEffect`, `ColorCorrectionEffect`, `DepthOfFieldEffect`) plus world emitters/lights (`ParticleEmitter`, `Smoke`, `Fire`, `Sparkles`, `Trail`, `Beam`, `PointLight`, `SpotLight`, `SurfaceLight`), including newly streamed instances via `DescendantAdded`. Original values are snapshotted and restored when turned off, on config load (`Z.StopAll()`), or when the script is killed.
- **Boost FPS (`FpsBoost`, default `false`)**: Lowers `settings().Rendering.QualityLevel` to `Level01` and `UserGameSettings.SavedQualityLevel` to `QualityLevel1`, disables `Lighting.GlobalShadows`, and disables post-processing effects; restores the previous quality level and shadows/effects when turned off. Both toggles save into named configs and re-apply on `Z.Restore()`.
- **Auto Equip Weapon (`AutoEquipEnabled`, default `false`)**: While your character has no tool with a `WeaponId` attribute equipped, finds a weapon tool in `Backpack` and equips it by firing `ReplicatedStorage.Inventory_Engine.Remotes.EquipRequest(InventorySerial)` with a `Humanoid:EquipTool` fallback (0.8 s cooldown, avoids double-toggle). Loop runs only while the toggle is enabled; restores on `Z.Restore()` after config load.
- **Infinite Jump, Noclip, Auto Loot, Loot farmed**: migrated from the removed **Other** tab into **Misc → Misc Features** and **Misc → Loot farmed** (same config keys `InfJumpEnabled`/`InfJumpBind`, `NoclipEnabled`/`NoclipBind`, `AutoLootEnabled`; all disabled by default). The reward hook and live loot stats watcher keep working from the Misc tab.
- **Fix Stuck (`Z.FixStuck`, keybind `FixStuckBind` default `"None"`)**: clears `HumanoidRootPart` velocities, unseats/clears `PlatformStand` (preserved while Fly/Magnet Farm is active), then scans upward and sideways with `OverlapParams`/`GetPartBoundsInBox` to move the character to the nearest non-colliding spot. Triggered by the **Fix Stuck** button in **Misc → Stuck Recovery** or its optional keybind.
- **Auto Fix Stuck (`AutoFixStuckEnabled`, default `false`)**: watches `Humanoid.MoveDirection`; when movement input is active for `AutoFixStuckDelay` seconds (default `4`, range `1–15`) while position stays within `0.75` studs, it runs the non-destructive unstuck routine automatically with a 3 s cooldown. Skips seated/dead/airborne characters, saves in named configs, and restores via `Z.Restore()`.

### Settings → Configurations
- **Create / Save**, **Select**, **Load**, **Overwrite**, **Delete** named configs in `kw_free/configs/<name>.json`.
- **Set / Clear Autoload** in `kw_free/autoload.txt`.
- **Dropdown sync**: config load/autoload restores config-backed dropdowns too (Auto Cast **Cast only on**, Magnet Auto Farm **Target Mode** and **Magnet targets**, **Select Dungeon**, **Select Event**). Pick lists are normalized so both `{ [mob] = true }` maps and legacy string-array configs load correctly.
- **Auto execute after teleport** via `queue_on_teleport` (with `ARVELIOHUB_SELF_URL` detection).
- **Kill Script (`Z.Kill()`)**: Stops all features, disconnects `KILL`-tracked connections/tasks, unanchors `HumanoidRootPart`, destroys HUD/widgets, and unloads Obsidian.

---

## Obsidian Adapter (`95_window_obsidian.lua`)

Maps WindUI-style calls in `97_tabs.lua` to `ObsidianOld.luau`:
- `window:Section{...}:Tab{...}` → `Window:AddTab`
- `tab:Section{Title, Icon}` → `Tab:AddGroupbox` (alternating left/right columns)
- `:Toggle` / `:Slider` / `:Dropdown` / `:Input` / `:Button` / `:Keybind` / `:Colorpicker` / `:Space` / `:Paragraph`
- Multi-dropdown `{ [val] = true }` maps to string arrays; `option:Set(val, false)` maps to `SetValue` without firing callbacks.
