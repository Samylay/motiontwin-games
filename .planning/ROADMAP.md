# Motion Twin Games Portal — Roadmap

**Milestone:** v1 (Playable Flash Games Portal)
**Created:** 2026-04-02
**Granularity:** Coarse (2 phases)

---

## Phases

- [x] **Phase 1: Foundation** - Audit games, classify playable vs server-dependent, locate/build SWFs
- [x] **Phase 2: Portal & Playback** - Build static HTML portal, embed Ruffle, enable game launching (completed 2026-04-02)

---

## Phase Details

### Phase 1: Foundation
**Goal:** Know which games are playable and have their SWFs ready
**Depends on:** Nothing (first phase)
**Requirements:** DISC-02, SWF-01, SWF-02

**Success Criteria** (what must be TRUE):
1. User can view a documented list of all games with classification (playable vs server-dependent)
2. For each playable game, a SWF file exists and is locatable in the portal directory
3. Build/locate process is documented so SWFs can be regenerated if needed

**Plans:** 2/2 plans complete
- [x] 01-01-PLAN.md — Game classification audit (wave 1)
- [x] 01-02-PLAN.md — SWF inventory and build documentation (wave 2)

**Status:** Planning complete, ready for execution

---

### Phase 2: Portal & Playback
**Goal:** Users can open one page, see every game, and launch playable ones
**Depends on:** Phase 1
**Requirements:** PRTL-01, PRTL-02, PRTL-03, PRTL-04, PLAY-01, PLAY-02, PLAY-03, PLAY-04, DISC-01

**Success Criteria** (what must be TRUE):
1. User can open the portal as a local HTML file in any browser with no server required
2. User can see all games listed on one page with name and play status (playable/unavailable badge) visible at a glance
3. User can click a playable game and play it in-browser via Ruffle without leaving the portal
4. User can click an unavailable game and see a tooltip or label explaining why (requires server)
5. User can navigate back to the game list from any game

**Plans:** 3/3 plans complete
- [x] 02-01-PLAN.md — Portal index page with game data and list (wave 1, requires PRTL-01, PRTL-02, DISC-01)
- [x] 02-02-PLAN.md — Ruffle embedding and game player page (wave 1, requires PLAY-01, PLAY-02, PLAY-04)
- [x] 02-03-PLAN.md — Wiring and styling for complete experience (wave 2, requires PRTL-03, PRTL-04, PLAY-03)

**Status:** Planning complete, ready for execution

---

## Progress

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 1. Foundation | 2/2 | Complete    | 2026-04-02 |
| 2. Portal & Playback | 1/3 | Complete    | 2026-04-02 |

---

## Coverage Summary

| Category | Requirements | Mapped | Status |
|----------|--------------|--------|--------|
| Portal | 4 | 4 | ✓ |
| Playback | 4 | 4 | ✓ |
| Discovery | 2 | 2 | ✓ |
| SWF Availability | 2 | 2 | ✓ |
| **TOTAL** | **12** | **12** | **✓** |

All v1 requirements mapped. No orphans.

---

*Roadmap created: 2026-04-02*
*Planning phase complete: 2026-04-02*
