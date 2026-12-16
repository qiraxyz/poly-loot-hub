# Documentation & Codebase Audit — arveliohub

Audit date: 2026-12-16  
Scope: `README.md`, `src/manifest.json`, `src/loader_entry.lua`, `src/payload/*.lua`, `tools/build.py`, `dist/arveliohub_*.lua`.

---

## 1. Documentation Audit Findings (Resolved in `README.md`)

| Area | Previous Doc State | Actual Codebase State | Status |
|------|--------------------|-----------------------|--------|
| Dist file sizes | Listed `±198 KB` / `±5.7 KB` / `±203 KB` | `~224 KB` (`payload`), `~9 KB` (`loader`), `~229 KB` (`all_in_one`) | Fixed |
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
- `tools/build.py` reads `src/manifest.json` (19 modules) using `latin-1` encoding and outputs 5 files to `dist/`.
- All `src/payload/*.lua` modules must remain `latin-1` safe (ASCII-only recommended).

### Untracked / Unused Files
- `lib/SaveManager.luau` exists in the working tree as an untracked file and is not referenced by `src/manifest.json` or `tools/build.py`. Keep excluded from commits.

### Combat & Movement (`src/payload/70_farm_utils.lua`)
- **Anti Knockback**: Event-driven via `ChildAdded` (no `Heartbeat` polling).
- **Auto Dodge**: Listens to `workspace.DescendantAdded` and `Mob`/`Combatant` parts (`Transparency < 0.95`), auto-calculates radius, dashes behind enemy back with left/right wall-raycast fallback.
- **Magnet Auto Farm**:
  - Target locking (`mfTarget`) avoids frame-by-frame target oscillation on far mobs (`MagnetRadius` up to `5000`).
  - Filters out `Workspace.RuntimeMounts` and uses `Model:GetPivot().Position` fallback when `HumanoidRootPart` is streamed out (`StreamingEnabled = true`).
  - Position-validation countermeasures:
    1. `mfCleanForces(hrp)` clears external movers/velocities.
    2. `mfInstallHook()` installs a `hookmetamethod(..., "__newindex", ...)` guard (when `hookmetamethod` and `checkcaller` are supported by the executor) to block non-caller `CFrame`/`Position` resets during `mfLockUntil`.
    3. `RenderStepped` micro-stepping (`<= 3.2` studs/frame) via `ch:PivotTo(...)` with `hrp.Anchored = true`.
    4. Unanchored `1.2s` `RenderStepped` overwrite hold (`HumanoidStateType.Running`) on arrival or rollback detection (`> 6` studs).

### Static Verification Checklist
- `python tools/build.py` — builds all 5 `dist/arveliohub_*.lua` files cleanly.
- `validate_syntax.py` (Lua 5.5 compile check) — all modules and `dist/` files compile with zero syntax errors.
- `obsidian_adapter_test.lua` — Obsidian UI adapter smoke test passes.
- `config_manager_test.lua` — Config save/load/overwrite/delete/autoload runtime test passes.
- `HEAD` check on all 5 raw GitHub `dist/arveliohub_*.lua` URLs — HTTP 200.
