---
gsd_state_version: 1.0
milestone: v1.0
milestone_name: milestone
status: unknown
last_updated: "2026-04-02T11:27:56.207Z"
progress:
  total_phases: 2
  completed_phases: 2
  total_plans: 5
  completed_plans: 5
---

# State: Motion Twin Games Portal

**Project:** Motion Twin Games Portal v1
**Milestone:** Playable Flash Games Portal
**Initialized:** 2026-04-02

---

## Project Reference

**Core Value:** You can open one page, see every game, click one, and play it.

**The Ask:** Build a local web portal that lists all ~25 Motion Twin Flash games and lets you launch and play them in the browser. Games that run client-side play via Ruffle emulator; server-dependent multiplayer games are listed but marked unavailable.

**Tech Stack:**

- Ruffle (Flash emulator, WASM-based)
- Static HTML/CSS/JS portal (no build step)
- Existing SWF files or compile from Haxe sources as needed

---

## Current Position

Phase: 2
Plan: Not started

## Key Context

### Game Categories (from PROJECT.md)

- **Client-side candidates:** Alphabounce, LaBourinette, Rockfaller, SkyWar, Galaxy55, Uppercup, Pioupiouz, Socrate, TeacherStory, KadoKado, CafeJeux, Arkadeo
- **Server-dependent:** Hordes, Mush, Dinoparc, DinoRPG, Hammerfest, Naturalchimie2, Muxxu, Miniville, MonsterHotel
- **Unknown/Audit needed:** Dinocard, TwinoidGoals, Burning Kiwi, Snake, and others

### Codebase Structure

- 25+ game directories with Haxe source, XML data, assets
- Custom MTT libraries in `libs-haxe2/` and `libs-haxe3/`
- Some games may have pre-built SWFs; others need compilation
- Ruffle must be embedded locally (no CDN)

### Constraints

- No automated tests, no CI in this codebase
- Some games may not work in Ruffle (ActionScript compatibility limits)
- Offline-first: no internet dependency
- Desktop browser only (no mobile)

---

## Phase Roadmap

| Phase | Goal | Requirements | Status |
|-------|------|--------------|--------|
| 1 | Audit games, classify, prepare SWFs | DISC-02, SWF-01, SWF-02 | Pending |
| 2 | Portal UI, Ruffle embedding, game launching | PRTL-01, PRTL-02, PRTL-03, PRTL-04, PLAY-01, PLAY-02, PLAY-03, PLAY-04, DISC-01 | Pending |

---

## Decisions

| Decision | Rationale | Status |
|----------|-----------|--------|
| Ruffle as Flash emulator | Only viable open-source SWF emulator for 2026 | Confirmed (PROJECT.md) |
| Static HTML portal (no framework) | Simplest possible, no build step, works offline | Confirmed (PROJECT.md) |
| Show all games, mark unavailable | Better than hiding — gives full picture of archive | Confirmed (PROJECT.md) |
| Coarse-grain phases (2 total) | Foundation → Portal/Playback is tight dependency, aggressive compression fits granularity | Applied |

---
- [Phase 01-foundation]: Inventory prioritizes existing SWFs (6 games) vs requiring builds (2 games)

## Blockers

None at roadmap stage. Ready for Phase 1 planning.

---

## Accumulated Context

### Questions for Phase 1 Planning

- Which SWF files already exist in the archive?
- Which games need recompilation?
- What's the classification process? (audit script or manual?)
- Where do SWFs go in the portal directory structure?

### Questions for Phase 2 Planning

- Where does Ruffle live? (local dir, CDN fallback, bundled?)
- Game launcher: inline iframe or full-page?
- Back navigation: browser back button or custom?
- Styling: minimal, themed to original games, or modern flat?

### Assumptions

- All 25 games are present in the archive (PROJECT.md validates this)
- Ruffle WASM + JS is available and embeddable
- Static file hosting (file:// or simple HTTP server) is acceptable
- No authentication, persistence, or session management needed

---

## Next Steps

1. **Phase 1 Planning:** `/gsd:plan-phase 1`
   - Audit games and build classification list
   - Locate SWF files
   - Document build/locate process
2. **Phase 2 Planning:** `/gsd:plan-phase 2`
   - Design portal layout
   - Embed Ruffle
   - Build game launching and navigation

---

### Quick Tasks Completed

| # | Description | Date | Commit | Directory |
|---|-------------|------|--------|-----------|
| 260402-iuy | Fix Ruffle API usage in portal/player.html | 2026-04-02 | ae2cc6f5 | [260402-iuy-fix-ruffle-api-usage-in-portal-player-ht](./quick/260402-iuy-fix-ruffle-api-usage-in-portal-player-ht/) |

---

*State initialized: 2026-04-02*
*Last updated: 2026-04-02 - Completed quick task 260402-iuy: Fix Ruffle API usage in portal/player.html*
