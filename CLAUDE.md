# Tylesser - Raid Ready

Raid help for WoW Forever's raids (started 2026-12-10, the user's "do all" of the raid ideas after the raids opened
on 2026-12-09). **WoW Forever only** (Interface 16001), like Codex. Workspace conventions in `E:/Games/Wow/CLAUDE.md`.

- **Raid.lua, RaidNotes.lua, RaidCheck.lua, RaidBags.lua, RaidLootData.lua (generated: tools/data/raid_loot.py),
  RaidLoot.lua, RaidTimers.lua, RaidWindow.lua are Codex's `Modules/Raid` files byte for byte, RaidLocales.lua is
  Codex's `Locales/RaidLocales.lua`** (`rr_test.lua` checks). Change one and copy it to the other. They read their
  host from `ns.raid` (C): `Settings`, `Data`, `Say`, `Scalable`, `Panel`, `Inset`, `Heading`, `Text`, `Color`,
  `Button`, `CloseButton`, `OpenOptions`, `FRAME`. Here `Host.lua` (RaidReadyDB: `settings`, `data`, `panelScale`;
  start at PLAYER_LOGIN); in Codex `Modules/Raid/Host.lua`. Design notes and Forever facts are in the files' headers
  and in Codex's CLAUDE.md (Modules/Raid).
- **One copy runs.** Codex's module has `standalone = "RaidReady"`: while this addon is loaded Codex leaves the job
  to it. If the player forces Codex's copy on, `TylesserCodex.RaidModuleOn()` is true at PLAYER_LOGIN and Raid Ready
  stays idle; `/raidready` and the compartment then open Codex's window (`TylesserCodex.ShowRaidWindow`).
- Notes, the raid check ("1:Q" / "1:S:...") and the break bar ("1:B:<s>") go between Raid Ready and Codex through
  the same addon message prefix `TylesserRaid`. Grown on 2026-12-10 (the user: "not enough features to be an addon",
  then "grow it first"): raid check, bags per raid, loot wish list with the raids' loot, pull / break timers.
- Options.lua: the settings page (one switch per part, the same choices as Codex's Page.lua), compartment, `/raidready`
  (`/rready`): window, `options`, `status`, `feedback`. Texts in Locales.lua (5 languages).
- Icon: `branding/source/icons.js` (the raid tile: crossed swords, a gold shield with a flame). On 2026-12-10 the
  resvg package was gone from the temp folder, so the SVG was written by icons.js and turned into PNG / Icon.tga
  with a headless Edge screenshot (transparent background) and Pillow; with resvg installed, `node icons.js` does it all.
- Tests: `node run.js rr_test.lua E:/Games/Wow/Addons/RaidReady` (this addon) and `codex_raid_test.lua` (the feature).
- Published 2026-12-10 (the user's "create project you self"): GitHub Tylesser/RaidReady, CurseForge 1866082
  (main category Boss Encounters, MIT, comments on, BuyMeACoffee), Wago ZKbqmw61 (slug tylesser-raid-ready, Boss
  Encounters).
- Dungeon lockouts (2026-12-24, for Hardcore, opens 2027-02-05 02:00 Istanbul): `C.ReadLocks` keeps isRaid false entries
  in `chars[key].dungeons` (raids stay in `locks`), `C.DungeonLocks`, `C.MaybeLocked` (Hardcore characters below 60: runs
  of the last 24 h the game lists no lockout for, shown muted; Blizzard doesn't say when the lockout starts), section in
  RaidWindow's `DungeonSpecs` (hidden while there is neither a lockout nor a Hardcore character). Whether the game
  reports Hardcore's lockouts in GetSavedInstanceInfo is unconfirmed: check in game.
- `RaidRuns.lua` (2026-12-20, twin of Codex Modules/Raid/RaidRuns.lua, byte for byte): every dungeon/raid run
  (`raidData.runs`: `list` (200 kept), `hour`, `refused`; `runPos`), copies told apart by creature GUIDs (only when
  readable, out of combat); "instances this hour" counts new instances in the last hour with neutral wording (the
  game's TRANSFER_ABORT_TOO_MANY_INSTANCES names no number); Runs tab and live panel (`RaidReadyRun` / `CodexRaidRun`,
  gamepad false). Settings `runs`, `hourLine`, `runPanel`. Untested in game.
