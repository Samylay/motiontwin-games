---
quick_id: 260402-iuy
description: Fix Ruffle API usage in portal/player.html
date: 2026-04-02
status: complete
tags: [ruffle, player, fix, flash]
key-files:
  modified:
    - portal/player.html
decisions: []
metrics:
  duration: "~5 minutes"
  completed_date: "2026-04-02"
  tasks_completed: 1
  files_modified: 1
---

# Quick Task 260402-iuy: Fix Ruffle API usage in portal/player.html — Summary

## One-liner

Fixed "player.load is not a function" by using the correct `RufflePlayer.newest().createPlayer()` factory sequence before calling `player.load({ url })`.

## What Was Done

Replaced the broken Ruffle initialization block in `portal/player.html` (lines 114-135).

**Before (broken):**
- Called `window.RufflePlayer.newest()` and stored result as `player`
- Called `player.load({ src: ... })` on the factory object (not a player element)
- Used branching logic to append `player.element`, `player.container`, or `player` directly

**After (correct):**
- `window.RufflePlayer.newest()` returns a **factory** — stored as `ruffle`
- `ruffle.createPlayer()` returns the actual DOM element — stored as `player`
- Player is styled (100% width, 100vh height), appended to container
- `player.load({ url: game.swfPath })` called on the actual player element

## Commits

| Task | Commit | Description |
|------|--------|-------------|
| 1 | 0149fbe7 | fix(260402-iuy): use correct Ruffle API sequence in portal/player.html |

## Deviations from Plan

None — plan executed exactly as written.

## Self-Check: PASSED

- [x] `portal/player.html` modified with correct API sequence
- [x] Commit 0149fbe7 exists
