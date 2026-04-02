# SWF Inventory for Playable Games

**Date:** 2026-04-02  
**Source:** games-classification.md (PLAYABLE games)  
**Total Games Audited:** 8 playable games

## Inventory Summary

| Game | Status | Primary SWF | Size | Total SWFs | Notes |
|------|--------|-------------|------|-----------|-------|
| CafeJeux | EXISTS | CafeJeux/games/power4/swf/gfx.swf | 479K | 19 | Multiple sub-games with compiled SWFs |
| Dinocard | EXISTS | Dinocard/client/fla/charSelect/characterSelect.swf | 493K | 14 | Character selection and fiche SWFs |
| Dinoparc | MISSING | N/A | N/A | 0 | Source code exists, needs compilation |
| Frutiparc | EXISTS | Frutiparc/Games/kaluga/anim/credits/credits.swf | 1.4M | 49 | Large collection of games with SWFs |
| KadoKado | EXISTS | KadoKado/Games/train/swf/game.swf | 1.3M | 189 | Mini-game collection with comprehensive SWFs |
| Pioupiouz | EXISTS | Pioupiouz/game/swf/temple.swf | 2.2M | 13 | Main game SWF plus supporting resources |
| Socrate | MISSING | N/A | N/A | 0 | FLA source only (8ball.fla, code.as, sentence.as) |
| Hammerfest | EXISTS | Hammerfest/swf/game.swf | 2.3M | 12 | Core game SWF plus animations and editor |

**Summary:**
- **Total PLAYABLE games:** 8
- **With existing SWFs (EXISTS):** 6 games
- **Needing compilation (MISSING):** 2 games
- **Total compiled SWF files:** 210 SWFs across all games
- **Total directory size:** Approximately 11MB (all SWF files combined)

## Detailed Inventory

### EXISTS [6 games with compiled SWFs]

#### **CafeJeux**
- **Status:** EXISTS
- **Primary SWF:** `CafeJeux/games/power4/swf/gfx.swf`
- **Size:** 479K (largest individual SWF)
- **Total SWF Count:** 19 files
- **SWF Locations:**
  - `CafeJeux/games/anticorps/swf/` — Antibodies game
  - `CafeJeux/games/belote/swf/` — Belote card game
  - `CafeJeux/games/clickfarm/swf/` — Click farm game
  - `CafeJeux/games/morpion/swf/` — Tic-tac-toe game
  - `CafeJeux/games/power4/swf/` — Connect-4 game
  - Plus additional games in similar structure
- **Build Source:** `CafeJeux/games/anticorps/game.hxml` (build configuration example)
- **Verification:** 
  ```bash
  file CafeJeux/games/power4/swf/gfx.swf  # Confirms Shockwave Flash format
  ls -lh CafeJeux/games/power4/swf/*.swf  # Lists all compiled games
  ```
- **Notes:** Collection of mini-games, each with their own SWF files. Ready for portal integration.

#### **Dinocard**
- **Status:** EXISTS
- **Primary SWF:** `Dinocard/client/fla/charSelect/characterSelect.swf`
- **Size:** 493K
- **Total SWF Count:** 14 files
- **SWF Locations:**
  - `Dinocard/client/fla/charFiche/charFiche.swf` — Character info screen
  - `Dinocard/client/fla/charSelect/characterSelect.swf` — Character selection (primary)
  - `Dinocard/client/fla/lecteur/lecteur.swf` — Media player
  - Additional FLA-compiled SWFs in client/fla/ subdirectories
- **Build Source:** No .hxml file found (likely uses Adobe Flash authoring)
- **Verification:**
  ```bash
  file Dinocard/client/fla/charSelect/characterSelect.swf
  ```
- **Notes:** Card-based game with multiple UI screens. SWFs compiled from Flash authoring files (.fla).

#### **Frutiparc**
- **Status:** EXISTS
- **Primary SWF:** `Frutiparc/Games/kaluga/anim/credits/credits.swf`
- **Size:** 1.4M
- **Total SWF Count:** 49 files
- **SWF Locations:**
  - `Frutiparc/Games/` — Main directory containing multiple game subdirectories
  - `Frutiparc/Games/burningKiwi/` — Burning Kiwi game
  - `Frutiparc/Games/kaluga/` — Kaluga game
  - `Frutiparc/Games/snake/` — Snake game
  - Each with `swf/`, `anim/`, or similar subdirectories containing compiled SWFs
- **Build Source:** No .hxml files found (compiled from source elsewhere)
- **Verification:**
  ```bash
  find Frutiparc/Games -name "*.swf" -type f | wc -l  # Should show 49
  ```
- **Notes:** Large collection of games. Burning Kiwi and Snake added to archive. Ready for portal.

#### **KadoKado**
- **Status:** EXISTS
- **Primary SWF:** `KadoKado/Games/train/swf/game.swf`
- **Size:** 1.3M
- **Total SWF Count:** 189 files
- **SWF Locations:**
  - `KadoKado/Games/` — Main game collection
  - Each sub-game in `[GameName]/swf/` directory
  - Includes Alphabounce, Atlanteine, Arkadeo, and many other mini-games
- **Build Source:** `KadoKado/Games/Alphabounce/project.hxml` (example build file)
- **Verification:**
  ```bash
  ls KadoKado/Games/*/swf/game.swf | wc -l
  ```
- **Notes:** Comprehensive mini-game collection. 189 SWFs across multiple games. Ready for portal.

#### **Pioupiouz**
- **Status:** EXISTS
- **Primary SWF:** `Pioupiouz/game/swf/temple.swf`
- **Size:** 2.2M
- **Total SWF Count:** 13 files
- **SWF Locations:**
  - `Pioupiouz/game/swf/` — Main game directory
  - `Pioupiouz/editor/swf/` — Editor and design tools
- **Build Source:** No .hxml file found (compiled from Haxe source in src/)
- **Verification:**
  ```bash
  file Pioupiouz/game/swf/temple.swf
  ls -lh Pioupiouz/game/swf/*.swf
  ```
- **Notes:** Bird-themed puzzle game with substantial compiled SWF. Editor also available.

#### **Hammerfest**
- **Status:** EXISTS
- **Primary SWF:** `Hammerfest/swf/game.swf`
- **Size:** 2.3M
- **Total SWF Count:** 12 files
- **SWF Locations:**
  - `Hammerfest/swf/game.swf` — Main game executable
  - `Hammerfest/swf/_anims.swf` — Animations library (1.2M)
  - `Hammerfest/swf/_code.swf` — Code module
  - `Hammerfest/swf/_editor.swf` — Level editor
- **Build Source:** No .hxml file located
- **Verification:**
  ```bash
  file Hammerfest/swf/game.swf
  ls -lh Hammerfest/swf/*.swf
  ```
- **Notes:** Arcade game with modular SWF structure (separate animations and code). Largest single game. Ready for portal.

### MISSING [2 games - need to be built]

#### **Dinoparc**
- **Status:** MISSING
- **Will need to be built from:** Source code in `Dinoparc/src/` (if Haxe source exists) or recreated from FLA files in `Dinoparc/design/` (if exists)
- **Current Content:** 
  - `Dinoparc/data/` — Game configuration data
  - `Dinoparc/www/` — Web assets and configuration
- **Build Process:** See SWF-BUILD-GUIDE.md for build instructions
- **Notes:** Classified as PLAYABLE but source code not yet compiled to SWF. Needs investigation of source structure.

#### **Socrate**
- **Status:** MISSING
- **Current Source Files:** 
  - `Socrate/8ball.fla` — Flash authoring file (quiz/8ball game)
  - `Socrate/code.as` — ActionScript code
  - `Socrate/sentence.as` — Additional ActionScript
  - `Socrate/motif/` — Design resources
- **Will need to be built from:** Flash authoring tools (Adobe Flash Professional or OpenSource equivalent)
- **Build Process:** See SWF-BUILD-GUIDE.md for build instructions
- **Notes:** FLA source available but not compiled. Educational/quiz game. Requires Flash authoring compilation.

## Build Candidates

Games that need SWF compilation are documented in SWF-BUILD-GUIDE.md with detailed instructions for:
1. **Locating source files** — Where the .hxml, .fla, or Haxe source code is
2. **Determining build requirements** — Which Haxe version, libraries, tools needed
3. **Running the build** — Step-by-step compilation commands
4. **Verifying output** — How to check if the SWF was created successfully

## Portal Integration Notes

### Ready for Phase 2 (No compilation needed)
- CafeJeux ✓
- Dinocard ✓
- Frutiparc ✓
- KadoKado ✓
- Pioupiouz ✓
- Hammerfest ✓

### Requires Phase 1 Extended (Compilation needed)
- Dinoparc — Investigate source, compile if possible
- Socrate — Compile from FLA using Flash authoring tools

### Usage in Portal
The portal will reference SWF locations from this inventory to load games via Ruffle emulator. For EXISTS games, use the documented paths directly. For MISSING games, follow the build guide to compile before Phase 2 portal integration.

---

**Created:** 2026-04-02  
**Purpose:** Provides Phase 2 portal with complete SWF location mapping for all playable games
