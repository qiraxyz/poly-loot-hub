# Documentation & Codebase Audit — arveliohub

Audit date: 2026-12-16  
Scope: `README.md`, `src/manifest.json`, `src/loader_entry.lua`, `src/payload/*.lua`, `tools/build.py`, `dist/arveliohub_*.lua`.

---

## 1. Documentation Audit Findings (Resolved in `README.md`)

| Area | Previous Doc State | Actual Codebase State | Status |
|------|--------------------|-----------------------|--------|
| Dist file sizes | Listed `±198 KB` / `±5.7 KB` / `±203 KB` | `~215 KB` (`payload`, obfuscated), `~11 KB` (`loader`, obfuscated), `~218 KB` (`all_in_one`, obfuscated) | Fixed |
| Default Accent Color | Listed `AccentColor = (125,85,255)` (purple) | Default red `DC3232` (`220, 50, 50`), customizable via `AccentHex` (`00_bootstrap_obsidian.lua`, `40_config.lua`) | Fixed |
| Config persistence | Claimed `default → config.json → autoload` | Auto `config.json` persistence disabled; explicit save/load/autoload only (`kw_free/configs/*.json`, `kw_free/autoload.txt`) | Fixed |
| Hide menu on load | Claimed enabled by default (`AutoShow = false`) | Disabled by default (`HideMenuOnLoad = false`); notifies with `0` keybind when enabled | Fixed |
| Keybinds widget | Undocumented | `KeyWidget = false` by default, toggleable in **Settings → Menu** | Added |
| Loading screen | Undocumented | `ARVELIOHUB_LOAD_UI` (`arveliohub_loading`) with `ARVELIOHUB_VERSION` (`v1.0.0`), destroyed in `99_finalize.lua` | Added |
| Combat features | `70_farm_utils` listed only as dungeon lock + noclip | Added Auto Attack, Auto Cast, event-driven Anti Knockback, red-hitbox Auto Dodge, and Magnet Auto Farm + position-validation countermeasures | Added |
| Default keybind | Undocumented | `MenuBind = "Zero"`, all other binds `"None"`, all toggles `false` (except `LazyTabs = true`) | Added |

---

## 2. Codebase & Architecture Audit

### Build & Encoding
- `tools/build.py` reads `src/manifest.json` (24 modules) using `latin-1` encoding and outputs 5 files to `dist/`.
- All 5 `dist` outputs are obfuscated by `tools/obfuscate.py` with 2 wrapper layers (LZSS + RC4-style stream cipher + Base64 chunks + checksum + randomized identifiers). Wrapper uses `loadstring` with `load` fallback, is Lua 5.1/Luau compatible (Roblox executors and Luau `loadstring`), and decrypt-roundtrip + execution tests pass for all outputs.
- All `src/payload/*.lua` modules must remain `latin-1` safe (ASCII-only recommended).

### Untracked / Unused Files
- `lib/SaveManager.luau` exists in the working tree as an untracked file and is not referenced by `src/manifest.json` or `tools/build.py`. Keep excluded from commits.
- `dist/poly-test-example.lua` is an untracked Luau reference script (uses `+=` operators) used only as behavioral reference for Dungeon Event mechanics; keep excluded from commits and from Lua 5.5 compile checks.

### Combat & Movement (`src/payload/70_farm_utils.lua`)
- **Anti Knockback**: Event-driven via `ChildAdded` (no `Heartbeat` polling).
- **Auto Dodge**: Listens to `workspace.DescendantAdded` and `Mob`/`Combatant` parts (`Transparency < 0.95`), auto-calculates radius, dashes behind enemy back with left/right wall-raycast fallback (`Z.DodgeStep` via Fly movers when flying, `AssemblyLinearVelocity` when on foot).
- **Magnet Auto Farm**:
  - Target locking (`mfTarget`) avoids frame-by-frame target oscillation on far mobs (`MagnetRadius` up to `5000`).
  - Filters out `Workspace.RuntimeMounts` and uses `Model:GetPivot().Position` fallback when `HumanoidRootPart` is streamed out (`StreamingEnabled = true`).
  - Uses `80_movement.lua` Fly physics (`BodyVelocity` + `BodyGyro` via `Z._farmFlyOn`/`Z._farmFlyOff` and `Z.MagnetStep`) paired with `K.farmNoclip("magnet", true)` so character passes through walls, never falls without ground, stays within melee `HitReach` (`MagnetDist = 5`), and keeps client/server positions synchronized for `WeaponAttack`.

### Static Verification Checklist
- `python tools/build.py` — builds all 5 `dist/arveliohub_*.lua` files cleanly.
- `validate_syntax.py` (Lua 5.5 compile check) — all modules and `dist/` files compile with zero syntax errors.
- `obsidian_adapter_test.lua` — Obsidian UI adapter smoke test passes.
- `config_manager_test.lua` - Config save/load/overwrite/delete/autoload runtime test passes.
- Config-backed dropdowns (`CastPick`, `MagnetPick`, `MagnetMode`, `DGDungeon`, `DEDungeon`) are registered on `t` and synced in `Z.Restore()`; `Z.PickMap`/`Z.PickArray` normalize map and legacy array pick tables, and `cfgApply`/`cfgSave` normalize `CastPick`/`MagnetPick` and deep-copy config values.
- `HEAD` check on all 5 raw GitHub `dist/arveliohub_*.lua` URLs — HTTP 200.

### Dungeon Reorganization
- Removed `93_pumpkin_dungeon.lua` and `"Dungeon Pumpkin"` category.
- Unified **Dungeon** tab (`93_dungeons.lua` + `92_dark_dungeon.lua`) covers Multi-Dungeon Auto Farm (`Auto (Any)`, `Dark Dungeon`, `Dracula Castle`, `Sand Temple`, `Inferno`, `Jungle / Cobra`), Dark Dungeon specialized mode, lobby auto-join, Auto Continue, and Auto Again.
- Added **Dungeon Event** tab (`93b_dungeon_event.lua`) covering **Yeti Boss** (`DEYetiEnabled`), **Yeti Peak** (`The Grinch` `ENTRANCE` follow + entrance flight), and **Christmas** (`XmasDungeon_Chain` room pathing + `Nutcracker King` invulnerable safe-ground mode), all using `80_movement.lua` Fly physics and defaulting to `false` / `"None"`.

### Misc Category (`55_perf.lua`)
- Added **Misc** tab placed above **Settings** with **Performance Mode** / **Boost FPS** toggles (config keys `PerfMode`, `FpsBoost`, both `false` by default).
- **Performance Mode**: snapshots and disables shadows, environment scale, shadow softness, water waves, post-processing effects, particles/emitters/trails/beams and local lights; watches `workspace`/`Lighting` `DescendantAdded` for new instances.
- **Boost FPS**: temporarily switches `settings().Rendering.QualityLevel` to `Level01` and `UserGameSettings.SavedQualityLevel` to `QualityLevel1`, disables shadows and post-processing effects.
- `Z.PerfReset()` restores all originals on `Z.StopAll()` / `Z.Kill()`; `Z.PerfSync()` re-applies saved state on `Z.Restore()` and config load.
- Added **Auto Equip Weapon** toggle (`AutoEquipEnabled`, default `false`) in the same **Misc** tab (`56_auto_equip.lua`): scans `LocalPlayer.Backpack` for a `Tool` with `WeaponId`, fires `ReplicatedStorage.Inventory_Engine.Remotes.EquipRequest` with `InventorySerial` (recursive `EquipRequest` fallback), and calls `Humanoid:EquipTool(tool)` as backup with a 0.8 s cooldown. Re-applied via `Z.Restore()`.
- Removed the **Other** tab and migrated Infinite Jump, Noclip, Auto Loot, Reset Loot Stats, Loot farmed, the reward hook, and loot stats watchers into **Misc** (`97_tabs.lua`; `Z.TABS_OPT` updated).
- Added **Stuck Recovery** in **Misc** (`57_fix_stuck.lua`): **Fix Stuck** button + `FixStuckBind` keybind (default `"None"`) calling `Z.FixStuck` (clears velocity, unseats, preserves `PlatformStand` while flying, relocates to nearest `GetPartBoundsInBox`-free spot), and **Auto Fix Stuck** toggle (`AutoFixStuckEnabled`, default `false`, `AutoFixStuckDelay` default `4`) monitoring `Humanoid.MoveDirection` vs position delta with a 3 s cooldown. Wired into `99_finalize.lua` keybind handling, `KeyWidget`, `Z.StopAll()`, and `Z.Restore()`.
- Added **Inventory → Auto Heal** and **Inventory → Auto Item** (`58_auto_consume.lua`): discovers healing/consumable items from known IDs plus `Inventory_Engine.Modules.ItemRegistry`, reads inventory from `Data_Client.PlayerData`, Backpack/Character tools (`InventorySerial`, `ItemId`, `IsConsumableTool`) and Hotbar GUI slots, equips via `EquipRequest` + `Humanoid:EquipTool` fallback, binds via `HotbarBindRequest` when needed, and calls `Tool:Activate()` while waiting for `IsDrinking`. **Auto Heal** (`HealEnabled`, `HealBind`, `HealStart`/`HealStop`, `HealFood`) has HP threshold hysteresis and restores the previous weapon; **Auto Item** (`AutoItemEnabled`, `AutoItemBind`, `AutoItemDelay`, `AutoItemList`) consumes selected consumables on an interval. Config defaults, `cfgApply`/`cfgSave` normalization for `HealFood`/`AutoItemList`, `KeyWidget`, `InputBegan` keybinds, `Z.StopAll()`, `Z.Restore()`, Home text, and docs updated.
