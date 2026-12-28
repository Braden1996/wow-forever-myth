# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org).

## [Unreleased]

## [0.6.2] - 2026-12-28

### Changed

- Update True Myth to 0.2.2 and WoW Forever types to 0.7.3. Build and check the bundle with Woof 0.3.7 and Sergeant 0.34.1.
- Check the runtime and documentation with stricter Luau, TypeScript and workspace dependency rules.

## [0.6.1] - 2026-12-18

### Changed

- Use True Myth 0.2.1 and WoW Forever types 0.7.2. Build with Woof 0.3.6 and Sergeant 0.27.1 under the default Linux memory limit.

## [0.6.0] - 2026-11-27

### Added

- `woof.toml` + `woof.lock` package management replacing `deps.toml` and `scripts/fetch.luau`, pinning
  `luau-true-myth` `v0.2.0` and `wow-forever-luau-types` `v0.7.0` with SHA-256 verification and transitive dependency
  metadata in release archives (`wow-forever-myth-0.6.0.zip`).
- Native LuaJIT runtime specs (`sgt test`) with Sergeant symbol-level caching alongside the full bundle and override
  coverage suites.

### Changed

- Migrated workspace orchestration, formatting, linting, strict Lua 5.1 static analysis, and typechecking from `moon`
  and `dprint` to [Sergeant](https://github.com/Braden1996/sergeant) (`v0.14.0`) with the `luau`, `lune`, `wow`,
  `woof`, `actionlint`, `zizmor`, and `lychee` plugins.
- Moved library sources into `packages/forever-myth/src/` (`@wow-forever-myth/forever-myth`, `"kind": "wow:lib"`).
  Release archives still ship runtime files under `src/`.

## [0.5.0] - 2026-11-16

### Changed

- Built against wow-forever-luau-types v0.6.0, which types non-flag enums as opaque `Enum_*` types. The bundle is
  unchanged; wrappers that take or return those enums follow, so pass and compare `Enum` values instead of numbers:
  item quality (`Enum_ItemQuality`) in `C_ArtifactUI`, `C_BlackMarket`, `C_Garrison`, `C_Item`, `C_TooltipInfo` and
  the global results, `Enum_ItemRedundancySlot` in `C_ItemUpgrade`, `Enum_InventoryType` in
  `C_Transmog` and `C_TransmogOutfitInfo`, and `Enum_PowerType` in `GetPowerRegenForPowerType`.

## [0.4.0] - 2026-11-16

### Changed

- Built against wow-forever-luau-types v0.5.0. The bundle is unchanged; some wrapper types follow the new
  definitions:
  - Now typed where they were `unknown`: `C_Club` member IDs (`GetAssignableRoles`, `GetClubMembers`,
    `GetMemberInfo`), `C_Intl.GetCharacterProperties`, `C_Intl.ParseCurrency` and `LuaLocaleContext:ParseCurrency`,
    `C_UnitAuras.AddAuraSound`'s `sound`, `C_VoiceChat.GetActiveChannelID`, and `castBarID` in `UnitCastingInfo`
    and `UnitChannelInfo`.
  - Now `unknown` where they were `LuaValueVariant`: `C_EncodingUtil.DeserializeCBOR`/`DeserializeJSON` and
    `C_Item.GetItemStats`/`GetItemStatDelta`. Narrow the result before use.

## [0.3.0] - 2026-11-16

### Added

- `Combat.run` and `Combat.outOfCombat`: tasks that wait for `PLAYER_REGEN_ENABLED` when `InCombatLockdown()` is true.
- `Timing.debounce` and `Timing.throttle`: wrap a function so that each call returns a task of the run that covered it.
- `Events.next` and `Events.nextBurst`: the next firing, or every firing in a window, of an event as a task.
  `ForeverMyth.EventReader<E, T>` checks a reader against the event's payload in the definitions.

### Changed

- Built against wow-forever-luau-types v0.4.1, which types unit tokens as strings. The generated wrappers and the
  bundle are unchanged.
- The documentation site takes its theme and components from the `starlight-warcraft` package.

## [0.2.1] - 2026-11-16

### Fixed

- `Async` load wrappers (`C_Item.GetItemInfoAsync`, `C_Item.GetItemNameByIDAsync`,
  `C_QuestLog.GetTitleForQuestIDAsync`) failed in the game with "attempt to call a table value" when their load
  event fired: the runtime used Luau's generalised iteration, which Lua 5.1 lacks and darklua does not lower.

### Added

- Gates against Luau-only iteration: the lint rejects it in `src/` and `wow/`, the build rejects it in the bundle,
  and `tests:lua51` runs the bundle under LuaJIT (pinned in mise) through a load event, a timer, records, `Into` and
  `Result`.

## [0.2.0] - 2026-11-16

### Changed

- Built and tested against wow-forever-luau-types v0.4.0, whose definitions type about 150 results of calls that
  may return nothing as `T?`. The wrappers are unchanged: those calls already returned `Maybe` here. Code that calls
  the raw API with the new definitions may get new nil-check errors; the wrapped calls do not.

### Added

- A documentation site at [braden1996.github.io/wow-forever-myth](https://braden1996.github.io/wow-forever-myth/): an
  introduction, guides with examples type-checked at build time (luau-web-checker), and an API reference generated
  from `src/` by starlight-luau, one page per namespace and widget type. Styled with a self-contained fork of
  warcraftcn/ui in `docs/src/wow-ui/`.

## [0.1.0] - 2026-11-15

### Added

- Generated wrappers for 1,895 WoW: Forever functions and widget methods, from wow-forever-luau-types v0.3.0's
  `api-shapes.json`: `Maybe<T>` for one nilable result, read-only records with Blizzard's result names for several,
  `Maybe<record>` when the call may return nothing. Protected functions are never wrapped.
- `FnInto(reuse, ...)` for every wrapper: refills a record or `Maybe` you already hold, allocating nothing once warm.
- Reviewed overrides: 17 boolean-first APIs as `Result` (such as `C_AddOns.LoadAddOn`), 3 cache loads as `Task`
  (`C_Item.GetItemInfoAsync`, `C_Item.GetItemNameByIDAsync`, `C_QuestLog.GetTitleForQuestIDAsync`) and
  `C_Timer.AfterAsync`.
- `dist/ForeverMyth.lua`, the Lua 5.1 bundle (darklua, luau-true-myth v0.1.0 included), tested in a Lua 5.1-only
  environment with a fake WoW API.

[Unreleased]: https://github.com/Braden1996/wow-forever-myth/compare/v0.5.0...HEAD
[0.5.0]: https://github.com/Braden1996/wow-forever-myth/compare/v0.4.0...v0.5.0
[0.4.0]: https://github.com/Braden1996/wow-forever-myth/compare/v0.3.0...v0.4.0
[0.3.0]: https://github.com/Braden1996/wow-forever-myth/compare/v0.2.1...v0.3.0
[0.2.1]: https://github.com/Braden1996/wow-forever-myth/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/Braden1996/wow-forever-myth/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/Braden1996/wow-forever-myth/releases/tag/v0.1.0
