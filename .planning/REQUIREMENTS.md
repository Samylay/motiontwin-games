# Requirements: Motion Twin Games Portal

**Defined:** 2026-04-02
**Core Value:** You can open one page, see every game, click one, and play it.

## v1 Requirements

### Portal

- [x] **PRTL-01**: User can open the portal as a local HTML file in a browser with no server required
- [x] **PRTL-02**: User can see all games listed on one page with name and play status visible at a glance
- [x] **PRTL-03**: User can click a game card to launch and play the game
- [x] **PRTL-04**: User can see why unavailable games cannot be played (tooltip or label: "requires server")

### Playback

- [x] **PLAY-01**: Ruffle (Flash emulator) is embedded locally so games run without internet or Flash Player
- [x] **PLAY-02**: User can play a client-side game in the browser via Ruffle without leaving the portal
- [x] **PLAY-03**: Games that need a backend server are shown but blocked with a clear "unavailable" state rather than a broken experience
- [x] **PLAY-04**: User can return to the game list from a game (back navigation works)

### Game Discovery

- [x] **DISC-01**: Each game entry shows the game name and a playable/unavailable badge
- [x] **DISC-02**: The portal correctly classifies each game as client-side playable or server-dependent (requires audit pass)

### SWF Availability

- [x] **SWF-01**: For each playable game, a compiled SWF is located or built so Ruffle can load it
- [x] **SWF-02**: The build/locate process is documented so SWFs can be regenerated if needed

## v2 Requirements

### Visual Polish

- **VIS-01**: Each game card has a thumbnail/screenshot
- **VIS-02**: Games are grouped by type or era
- **VIS-03**: Portal has a search or filter field

### Hosting

- **HOST-01**: Portal can be served from a simple HTTP server for slightly better Ruffle compatibility
- **HOST-02**: Portal can be deployed to a static host for sharing with others

### Server Games

- **SERV-01**: Local backend server set up for at least one multiplayer game (Hordes or Mush)

## Out of Scope

| Feature | Reason |
|---------|--------|
| Setting up backend servers | High complexity, dedicated milestone |
| Public hosting | Local-only for this milestone |
| Rewriting games to HTML5 | Massive effort, Ruffle handles SWF |
| Mobile/touch support | Desktop browser only for now |
| User accounts or save syncing | No server, no auth needed locally |

## Traceability

| Requirement | Phase | Status |
|-------------|-------|--------|
| DISC-02 | Phase 1 | Complete |
| SWF-01 | Phase 1 | Complete |
| SWF-02 | Phase 1 | Complete |
| PRTL-01 | Phase 2 | Complete |
| PRTL-02 | Phase 2 | Complete |
| PRTL-03 | Phase 2 | Complete |
| PRTL-04 | Phase 2 | Complete |
| DISC-01 | Phase 2 | Complete |
| PLAY-01 | Phase 2 | Complete |
| PLAY-02 | Phase 2 | Complete |
| PLAY-03 | Phase 2 | Complete |
| PLAY-04 | Phase 2 | Complete |

**Coverage:**
- v1 requirements: 12 total
- Mapped to phases: 12
- Unmapped: 0 ✓

---

*Requirements defined: 2026-04-02*
*Last updated: 2026-04-02 after roadmap creation*
