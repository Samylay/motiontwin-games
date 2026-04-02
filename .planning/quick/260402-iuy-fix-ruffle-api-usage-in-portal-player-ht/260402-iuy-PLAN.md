---
quick_id: 260402-iuy
description: Fix Ruffle API usage in portal/player.html
date: 2026-04-02
status: ready
---

# Quick Task 260402-iuy: Fix Ruffle API usage in portal/player.html

## Goal

Fix "player.load is not a function" error by using the correct Ruffle API sequence.

## Root Cause

`window.RufflePlayer.newest()` returns a **source/factory**, not a player element.
Calling `.load()` directly on it fails. Must call `.createPlayer()` first.

## Correct API Sequence

```js
const ruffle = window.RufflePlayer.newest();  // factory
const player = ruffle.createPlayer();          // actual DOM element
container.appendChild(player);                 // attach to DOM first
player.load({ url: swfPath });                 // then load
```

## Tasks

### Task 1: Fix Ruffle initialization in portal/player.html

**File:** `portal/player.html`

**Action:** Replace the broken Ruffle init block (lines ~116–143) with the correct API sequence:
1. Get factory via `window.RufflePlayer.newest()`
2. Create player element via `ruffle.createPlayer()`
3. Style the player to fill the container (100% width/height)
4. Append player to container
5. Call `player.load({ url: game.swfPath })`
6. Remove the fallback `player.element` / `player.container` branching (no longer needed)

**Verify:** Open portal in browser, click a playable game — Ruffle loads without console errors.

**Done:** Player loads SWF and renders in the game container.
