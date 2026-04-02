# Motion Twin Games Portal

## What This Is

A local web portal that lists all ~25 Motion Twin Flash games from this archive and lets you launch and play them in the browser. Games that can run client-side are playable via a Flash emulator (Ruffle); server-dependent multiplayer games are listed but marked as unavailable until backends exist.

## Core Value

You can open one page, see every game, click one, and play it.

## Requirements

### Validated

- ✓ 25 game source archives exist (Alphabounce, Arkadeo, CafeJeux, Dinocard, Dinoparc, DinoRPG, Frutiparc, Galaxy55, Hammerfest, Hordes, KadoKado, LaBourinette, Miniville, MonsterHotel, Mush, Muxxu, Naturalchimie2, Pioupiouz, Rockfaller, SkyWar, Socrate, TeacherStory, TwinoidGoals, Uppercup, and more) — existing
- ✓ Games compiled to SWF (Haxe → Flash) with custom MTT libraries — existing
- ✓ Some games are self-contained Flash clients (no server needed) — existing
- ✓ 9 games classified as client-side playable via Ruffle: CafeJeux, Dinocard, Frutiparc, Hammerfest, KadoKado, Pioupiouz, Socrate, Dinoparc, and one more — Validated in Phase 1: Foundation
- ✓ 6 playable games have existing SWFs ready; 2 require compilation from source — Validated in Phase 1: Foundation
- ✓ SWF build/locate process documented in SWF-BUILD-GUIDE.md — Validated in Phase 1: Foundation

### Active

- [ ] Portal HTML page listing all games with name, thumbnail/icon, and play status
- [ ] Games playable in-browser via Ruffle (Flash emulator embedded in portal)
- [ ] Server-dependent games shown but marked as "unavailable" with a tooltip explaining why
- [ ] Each game opens in the portal (inline or full-page) without leaving the hub

### Out of Scope

- Setting up backend servers for multiplayer games (Hordes, Mush, Dinoparc, etc.) — out of scope for this milestone
- Public hosting — local only for now
- Recompiling games from source unless required — use existing SWFs where available
- Mobile or touch support — desktop browser only

## Context

- **Codebase:** 25+ game directories, each self-contained with Haxe source, XML data, and assets. Compiled to SWF via Haxe + swfmake.
- **Flash is dead:** Flash Player was discontinued December 2020. To run SWF in a browser today, Ruffle (a Rust/WASM Flash emulator) is the standard open-source solution.
- **Game categories (audited in Phase 1):**
  - Playable (9): CafeJeux, Dinocard, Dinoparc, Frutiparc, Hammerfest, KadoKado, Pioupiouz, Socrate + 1 more — client-side only, SWFs ready or buildable
  - Server-dependent (14): Alphabounce, Arkadeo, DinoRPG, Galaxy55, Hordes, LaBourinette, Miniville, MonsterHotel, Mush, Muxxu, Naturalchimie2, Rockfaller, SkyWar, TeacherStory, Uppercup
  - See: `.planning/phases/01-foundation/games-classification.md` and `swf-inventory.md`
- **Libs:** Custom Motion Twin libraries in `libs-haxe2/` and `libs-haxe3/` (bumdum, DepthManager, Rand, etc.) required at compile time
- **No automated tests** — no CI, no test framework in this codebase

## Constraints

- **Tech stack:** Portal is plain HTML/CSS/JS — no build toolchain for the portal itself (keep it simple, open with a browser)
- **Ruffle:** Must be embedded locally (no CDN dependency for offline use)
- **SWF availability:** Some games may not have pre-built SWFs; those need to be compiled first or skipped
- **Compatibility:** Ruffle does not support 100% of ActionScript — some games may not work despite best efforts

## Key Decisions

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| Ruffle as Flash emulator | Only viable open-source option for in-browser SWF in 2026 | — Pending |
| Static HTML portal (no framework) | Simplest possible stack, no build step, works offline | — Pending |
| Show all games, mark unavailable | Better than hiding — gives full picture of the archive | — Pending |

## Evolution

This document evolves at phase transitions and milestone boundaries.

**After each phase transition:**
1. Requirements invalidated? → Move to Out of Scope with reason
2. Requirements validated? → Move to Validated with phase reference
3. New requirements emerged? → Add to Active
4. Decisions to log? → Add to Key Decisions
5. "What This Is" still accurate? → Update if drifted

**After each milestone:**
1. Full review of all sections
2. Core Value check — still the right priority?
3. Audit Out of Scope — reasons still valid?
4. Update Context with current state

---
*Last updated: 2026-04-02 after Phase 1: Foundation*
