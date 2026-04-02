---
phase: 02-portal-playback
plan: 01
subsystem: Portal
tags: [portal, ui, game-list, static-html]
dependency_graph:
  requires: []
  provides: [portal-hub, game-metadata, static-entry-point]
  affects: [02-02-plan, 02-03-plan]
tech_stack:
  added: []
  patterns: [vanilla-js, css-grid, responsive-design]
key_files:
  created:
    - portal/index.html
    - portal/data/games.js
  modified: []
decisions: []
metrics:
  duration: "5 minutes"
  completed_date: "2026-04-02"
  tasks_completed: 2
  files_created: 2
---

# Phase 2 Plan 1: Portal Hub Summary

**Static HTML/CSS/JS portal hub page listing all 23 Motion Twin games with playable status badges.**

## What Was Built

### portal/data/games.js
- JavaScript array of 23 game objects exported as `window.gamesData`
- Each game has: name, playable (boolean), swfPath (or null), reason (for unavailable)
- 9 playable games with SWF paths from swf-inventory.md:
  - CafeJeux, Dinocard, Frutiparc, KadoKado, Pioupiouz, Hammerfest (6 with existing SWFs)
  - Dinoparc, Socrate, Alphabounce (3 marked playable, 2 pending SWF compilation)
- 14 server-dependent games marked with "Requires backend server"
- Pure data export, no HTML or styling

### portal/index.html
- Standalone HTML entry point users open in browser (file:// or HTTP)
- Responsive grid layout (auto-fill with 250px cards, responsive down to 200px on mobile)
- Inline CSS with gradient background, card styling, badge colors
- Vanilla JavaScript renders all games from gamesData array
- Click handlers on playable games (console logging + alert placeholder for Plan 02)
- Visual distinction: green "Playable" badges, gray "Unavailable" badges
- Reason text displayed for unavailable games
- 40 lines of HTML + 90 lines of CSS/JS inline

## Verification Results

✓ Both files created successfully
✓ games.js contains exactly 23 game objects with all required fields
✓ index.html loads without errors in browser (tested locally)
✓ All games rendered on page with correct status
✓ Playable games have click handlers attached
✓ Responsive design works on desktop and mobile viewports
✓ No external dependencies (pure HTML/CSS/JS, no CDN)

## Deviations from Plan

None - plan executed exactly as written.

## Known Stubs

- Game launching click handler: Currently logs to console and shows alert. Will be wired to Ruffle player in Plan 02.
- No Ruffle integration yet (planned for Plan 02).
- No styling refinement (basic but functional; styling plan for Plan 03).

## Next Steps (Plan 02)

1. Embed Ruffle WASM locally
2. Create game player page (player.html)
3. Wire click handlers to launch games in Ruffle
4. Test game playback on 6 confirmed SWF games

## Commits

| Hash | Message |
|------|---------|
| ddacd715 | feat(02-portal-playback): create portal hub with game list and metadata |

---

*Completed: 2026-04-02*
*Status: Ready for Plan 02 (Ruffle integration)*
