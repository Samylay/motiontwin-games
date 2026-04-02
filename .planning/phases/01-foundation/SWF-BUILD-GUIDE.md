# SWF Build and Locate Guide

**Date:** 2026-04-02  
**Audience:** Anyone needing to regenerate SWFs or find existing ones  
**Status:** Complete guide for all 8 playable games

## Quick Start

### Option A: Use Existing SWFs (Most Games - 6 games)

**For these games, SWFs are already compiled and ready to use:**
- CafeJeux ✓
- Dinocard ✓
- Frutiparc ✓
- KadoKado ✓
- Pioupiouz ✓
- Hammerfest ✓

**Steps:**
1. Check `swf-inventory.md` for your game's SWF location
2. If Status = EXISTS, the SWF is already in the repo — no build needed
3. Portal Phase 2 will load directly from the game directory
4. Proceed to "Portal Integration" section below

### Option B: Build from Source (For Missing SWFs - 2 games)

**For these games, SWFs need to be compiled before portal use:**
- Dinoparc — Needs investigation and build setup
- Socrate — Requires Flash authoring compilation

**Steps:**
1. Ensure Haxe compiler installed: `haxe --version`
2. Navigate to game directory or build subdirectory
3. Run appropriate build command from "Per-Game Build Details" section
4. Verify SWF appears in output location (usually `swf/` subdirectory)
5. Test in Ruffle emulator before adding to portal (Phase 2)

## Requirements

### To Locate Existing SWFs

- Access to this repository (already have)
- `file` command or text editor to verify SWF format
- Standard Unix tools (`find`, `ls`, `grep`)

### To Build from Source

**Essential:**
- Haxe compiler (2.x or 3.x, depending on game)
  - Download: https://haxe.org/download/
  - Verify: `haxe --version` should show version number
- haxelib (Haxe library manager, comes with Haxe)
  - Verify: `haxelib list` shows installed libraries
- Standard build tools (`make`, `cp`)

**Optional:**
- swfmake — Post-compilation SWF assembly (recommended, many .hxml files use it)
  - Usually called automatically by Haxe via `-cmd swfmake` in .hxml files
- obfu9 — SWF obfuscation tool (used by some games for code protection)
- Adobe Flash Professional or OpenSource equivalent (only if compiling .fla files)

**Time estimate:**
- First build: 5-10 minutes per game (includes library download and setup)
- Subsequent builds: 30 seconds to 2 minutes

## Process

### Step 1: Check if SWF Already Exists

```bash
# Method 1: Use swf-inventory.md (easiest)
# Look up your game name and check the Status column

# Method 2: Search manually
find [GameName] -name "*.swf" -type f 2>/dev/null | head -5
```

**If SWF found:** Skip to Step 4 (Verification). You don't need to compile anything.

**If no SWF found:** Proceed to Step 2.

### Step 2: Determine Build Method

Games are built using one of three methods:

**Method A: Haxe + .hxml (Most common)**
- Games with `.hxml` files in source directory
- Build command: `haxe [game]/path/to/file.hxml`
- Output: SWF file specified in .hxml `-swf` directive
- Examples: Alphabounce, Frutiparc games, KadoKado games

**Method B: Makefile automation**
- Games with `Makefile` in source directory
- Build command: `make` (in the directory with Makefile)
- Output: Defined in Makefile (usually copies SWF to web directory)
- Examples: Alphabounce/client/Makefile, CafeJeux games

**Method C: Flash authoring (.fla)**
- Games with Flash Designer project files (.fla)
- Build tool: Adobe Flash Professional or open-source equivalent
- Build command: Open .fla file and export/compile to SWF
- Output: Usually specified in Flash publish settings
- Examples: Socrate (8ball.fla), Dinocard (client/fla/*.fla)

**For each playable game, the appropriate method is listed in "Per-Game Build Details" section.**

### Step 3: Build from Source

#### Using Haxe + .hxml

```bash
# Navigate to repository root
cd /path/to/motiontwin-games

# Run Haxe compiler with build file
haxe [RelativePath]/[game].hxml

# Example for Frutiparc game:
haxe Frutiparc/Games/burningKiwi/bkiwi.hxml
```

**What happens:**
1. Haxe reads the .hxml file for compilation settings
2. Haxe compiles Haxe source (.hx) files to SWF format
3. If .hxml specifies `-cmd swfmake`, swfmake runs to assemble resources
4. SWF file appears in location specified by .hxml `-swf` directive
5. Build complete — SWF ready to use

**Common .hxml options explained:**
- `-swf [path]` — Output file path (e.g., `-swf swf/game.swf`)
- `-main [Class]` — Main class to compile (entry point)
- `-cp [path]` — Source code directory
- `-lib [library]` — Load library (e.g., `-lib format`)
- `-D [flag]` — Compiler define (e.g., `-D prod` for production)
- `-swf-version [n]` — Flash version target (8-11)
- `-cmd [tool]` — Run post-compilation command (e.g., `-cmd swfmake`)

#### Using Makefile

```bash
# Navigate to directory with Makefile
cd /path/to/motiontwin-games/[GamePath]

# Run make (uses Makefile automation)
make

# Output location is defined in Makefile
```

**Typical Makefile content:**
```makefile
all:
    haxe prod.hxml          # Calls Haxe with production build settings
    cp swf/output.swf ../web/  # Copies result to web directory
```

#### Using Flash Authoring

For Socrate and similar games:

1. Open Adobe Flash Professional
2. File → Open → Select `.fla` file
3. File → Publish Settings
4. Select SWF format and output path
5. File → Publish (or Export SWF)
6. SWF file created at specified location

**Alternative (Linux):** Use open-source tools like Animate.cc or other Flash replacements (limited support for older .fla formats).

### Step 4: Verify SWF

```bash
# Verify file format and properties
file [path-to-swf]  # Should show "Macromedia Flash data" with SWF version
ls -lh [path-to-swf]  # Shows file size
strings [path-to-swf] | head -5  # Shows embedded strings (if needed for debugging)

# Example:
file Alphabounce/web/swf/game.swf
# Output: Alphabounce/web/swf/game.swf: Macromedia Flash data (version 8)
```

**Success indicators:**
- File command shows "Macromedia Flash data"
- File size > 0 bytes
- File is readable and not corrupted

**If verification fails:**
- Check the build directory for error messages
- Verify .hxml file path is correct
- See Troubleshooting section below

### Step 5: Test in Ruffle (Optional but Recommended)

Before adding to portal, optionally test SWF in Ruffle emulator:

```bash
# Save SWF to a test directory
cp [path-to-swf] /tmp/test_game.swf

# Open in web browser with Ruffle loaded
# (Phase 2 portal will do this automatically)
```

Or download Ruffle standalone: https://ruffle.rs/

**What to test:**
- Game loads without errors
- UI is responsive
- Graphics display correctly
- Audio plays (if applicable)
- Game is playable (basic interaction works)

## Per-Game Build Details

All 8 playable games with build/locate information:

### CafeJeux

- **Status:** EXISTS
- **SWF Location:** `CafeJeux/games/[game_name]/swf/` (multiple games)
- **Build Files:** 
  - `CafeJeux/games/anticorps/game.hxml` (example structure)
  - Each sub-game has similar structure
- **Build Method:** Haxe + .hxml
- **Build Command:**
  ```bash
  cd /path/to/motiontwin-games
  haxe CafeJeux/games/anticorps/game.hxml
  ```
- **Output Location:** Check `.hxml` file for `-swf` directive (typically `games/[game]/swf/game.swf`)
- **Special Notes:** 
  - Collection of mini-games (Anticorps, Belote, Clickfarm, Morpion, Power4, etc.)
  - Each game is independently compilable
  - Ready for portal — no compilation needed
- **Verification:** `file CafeJeux/games/power4/swf/gfx.swf` confirms format

### Dinocard

- **Status:** EXISTS
- **SWF Location:** `Dinocard/client/fla/` (multiple FLA-compiled SWFs)
  - `charSelect/characterSelect.swf` (primary — 493K)
  - `charFiche/charFiche.swf`
  - `lecteur/lecteur.swf`
- **Build Files:** Adobe Flash .fla files (no .hxml files found)
- **Build Method:** Flash authoring (FLA → SWF)
- **Build Command:**
  ```bash
  # Using Flash Professional
  # Open: Dinocard/client/fla/charSelect/characterSelect.fla
  # Publish as SWF (File → Publish)
  ```
- **Output Location:** `Dinocard/client/fla/[component]/[component].swf`
- **Special Notes:**
  - UI screens compiled from Flash authoring files
  - Each .fla file is independent
  - Ready for portal — no compilation needed
- **Verification:** `file Dinocard/client/fla/charSelect/characterSelect.swf` confirms format

### Dinoparc

- **Status:** MISSING
- **SWF Location:** TBD (needs build)
- **Current Content:**
  - `Dinoparc/data/` — Configuration
  - `Dinoparc/www/` — Web assets
  - No source code found (likely not included or incomplete)
- **Build Method:** TBD (requires source code investigation)
- **Build Command:** TBD
- **Output Location:** TBD
- **Special Notes:**
  - Classified as PLAYABLE but source code not yet found or compiled
  - May require custom build setup
  - Priority: Investigate source code availability before attempting build
  - If source unavailable, skip and mark as unavailable in portal
- **Next Steps:** Search for source code in archive or git history

### Frutiparc

- **Status:** EXISTS
- **SWF Location:** `Frutiparc/Games/[game]/` (49 total SWFs)
  - `Frutiparc/Games/burningKiwi/` — Burning Kiwi game
  - `Frutiparc/Games/kaluga/anim/credits/credits.swf` (1.4M, largest)
  - `Frutiparc/Games/snake/` — Snake game
  - Multiple other game subdirectories
- **Build Files:** Likely .hxml files in subdirectories (check `Games/[game]/`)
- **Build Method:** Haxe + .hxml (inferred from structure)
- **Build Command:**
  ```bash
  cd /path/to/motiontwin-games
  haxe Frutiparc/Games/burningKiwi/[game].hxml
  # Adjust path for specific game
  ```
- **Output Location:** Check individual game's .hxml for `-swf` directive
- **Special Notes:**
  - Large game collection with 49 pre-compiled SWFs
  - Each game is independent
  - Ready for portal — no compilation needed
- **Verification:** `file Frutiparc/Games/kaluga/anim/credits/credits.swf`

### KadoKado

- **Status:** EXISTS
- **SWF Location:** `KadoKado/Games/[game]/swf/game.swf` (189 total)
  - Mini-game collection with extensive SWF set
  - Largest single-game SWF: ~1.3M
  - Examples: Alphabounce, Atlanteine, Arkadeo, and many others
- **Build Files:** `KadoKado/Games/Alphabounce/project.hxml` (example)
- **Build Method:** Haxe + .hxml
- **Build Command:**
  ```bash
  cd /path/to/motiontwin-games
  haxe KadoKado/Games/[game]/project.hxml
  # Or:
  make -C KadoKado/Games/[game]/
  ```
- **Output Location:** `KadoKado/Games/[game]/swf/game.swf`
- **Special Notes:**
  - Comprehensive mini-game collection
  - 189 pre-compiled SWFs across multiple games
  - Each game is independently playable
  - Ready for portal — no compilation needed
- **Verification:** `ls KadoKado/Games/*/swf/game.swf | wc -l` shows 189 games

### Pioupiouz

- **Status:** EXISTS
- **SWF Location:** 
  - `Pioupiouz/game/swf/temple.swf` (primary — 2.2M)
  - Plus additional SWFs in game/swf/ and editor/swf/
- **Build Files:** No .hxml found (pre-compiled)
- **Build Method:** Unknown (possibly compiled offline or via Makefile)
- **Build Command:** See Makefile if present, or manual Haxe command with source introspection
  ```bash
  make -C Pioupiouz/game/
  # Or:
  haxe Pioupiouz/game/[build-file].hxml
  ```
- **Output Location:** `Pioupiouz/game/swf/temple.swf`
- **Special Notes:**
  - Bird-themed puzzle game
  - Large main SWF (2.2M)
  - Also includes editor SWFs
  - Ready for portal — no compilation needed
- **Verification:** `file Pioupiouz/game/swf/temple.swf`

### Socrate

- **Status:** MISSING
- **SWF Location:** TBD (needs compilation from FLA)
- **Current Content:**
  - `Socrate/8ball.fla` — Flash authoring file (384K)
  - `Socrate/code.as` — ActionScript code
  - `Socrate/sentence.as` — ActionScript code
  - `Socrate/motif/` — Design resources
- **Build Method:** Flash authoring (FLA → SWF)
- **Build Command:**
  ```bash
  # Option 1: Adobe Flash Professional
  # 1. Open Socrate/8ball.fla
  # 2. File → Publish Settings
  # 3. Select "Flash (.swf)"
  # 4. File → Publish
  
  # Option 2: Open-source alternative (limited support)
  # Animate.cc, FFmpeg, or other Flash compiler
  ```
- **Output Location:** `Socrate/` (output path depends on Flash publish settings, usually same directory)
- **Special Notes:**
  - Educational/quiz game (8 Ball theme)
  - FLA source available but not pre-compiled
  - Requires Flash authoring tools
  - Moderate priority — small game, good for testing portal
  - If Flash tools unavailable, skip compilation
- **Next Steps:** Set up Flash authoring tools or find alternative SWF compiler

### Hammerfest

- **Status:** EXISTS
- **SWF Location:**
  - `Hammerfest/swf/game.swf` (primary — 2.3M)
  - `Hammerfest/swf/_anims.swf` (animations library — 1.2M)
  - `Hammerfest/swf/_code.swf` (code module)
  - `Hammerfest/swf/_editor.swf` (level editor)
- **Build Files:** Unknown location (pre-compiled)
- **Build Method:** Unknown (likely Haxe but no .hxml visible)
- **Build Command:** 
  ```bash
  # Search for build file first:
  find Hammerfest -name "*.hxml" -o -name "Makefile"
  # If found, use haxe or make command accordingly
  ```
- **Output Location:** `Hammerfest/swf/game.swf`
- **Special Notes:**
  - Arcade game with modular SWF structure
  - Large main SWF (2.3M)
  - Includes animation and code modules
  - Modular design (separate animation and code SWFs)
  - Ready for portal — no compilation needed
- **Verification:** `file Hammerfest/swf/game.swf` and `ls -lh Hammerfest/swf/*.swf`

## Troubleshooting

### Haxe not found

**Error:** `command not found: haxe` or `haxe: No such file or directory`

**Solution:**
```bash
# Check if installed
which haxe

# If not installed, download from:
# https://haxe.org/download/

# Install (macOS with Homebrew):
brew install haxe

# Install (Linux - Ubuntu/Debian):
sudo apt-get install haxe

# Install (Windows):
# Download installer from haxe.org

# Verify installation:
haxe --version
# Should show: version 3.x.x or 2.x.x
```

### Build fails with library error

**Error:** `Error: Library format not found` or similar library missing error

**Cause:** A `.hxml` file requires a Haxe library that isn't installed locally

**Solution:**
```bash
# List installed libraries
haxelib list

# Check .hxml file for -lib directives
grep "^-lib" [game]/[path]/file.hxml

# Install missing library
haxelib install [libname]
# Example:
haxelib install format

# Re-run build:
haxe [game]/file.hxml
```

**Common libraries needed:**
- `format` — Data format handling (most common)
- `DepthManager` — Depth sorting for display
- `swfmake` — SWF resource assembly

### Build fails with "Main class not found"

**Error:** `Error: Class not found : [ClassName]`

**Cause:** `.hxml` file specifies incorrect main class or source path is wrong

**Solution:**
1. Check `.hxml` `-main` directive — should match an actual `.hx` file in the source path
2. Check `.hxml` `-cp` directives — should point to directories containing source files
3. Verify source files exist in those directories

```bash
# Example:
# .hxml says: -main Manager
# Check: Does src/Manager.hx exist?
ls -la Alphabounce/client/src/Manager.hx
```

### Ruffle rejects the SWF

**Error:** Game won't load in Ruffle, or shows error message

**Cause:** 
- Some ActionScript 3 features not fully supported by Ruffle
- SWF compiled for newer Flash Player than Ruffle supports
- Corrupted SWF file

**Solution:**
```bash
# Check SWF version
file [path-to-swf]
# Shows: "version 8", "version 9", "version 10", etc.

# Older versions (8-9) work better in Ruffle
# Newer versions (10+) may have compatibility issues

# For newer SWF, try rebuilding with older target:
# Edit .hxml, change: -swf-version 10 → -swf-version 8
# Re-run build and test
```

**Ruffle compatibility:**
- SWF 8-9: Best support
- SWF 10-11: Good support (with some limitations)
- ActionScript 3 features: Gradually improving (check Ruffle GitHub for latest status)

**Check Ruffle compatibility:**
- Ruffle documentation: https://github.com/ruffle-rs/ruffle
- Ruffle demo: https://ruffle.rs/ (try uploading your SWF)

### SWF is outdated

**Situation:** Game in portal works but graphics/gameplay seem old compared to original

**Cause:** SWF compiled from old source code (games archived in 2001-2015)

**Solution:**
```bash
# Rebuild using current .hxml to update SWF
haxe [game]/path/to/file.hxml

# New SWF may have different behavior but should be functionally similar
# This is expected — games are from archive, not actively developed
```

### Still stuck?

1. Check if build file exists: `find [GameName] -name "*.hxml" -type f`
2. Check for Makefile: `find [GameName] -name "Makefile" -type f`
3. Check FLA files: `find [GameName] -name "*.fla" -type f`
4. Review game's README if present: `find [GameName] -name "README*"`
5. Search git history for build instructions: `git log --all --grep="build" -- [GameName]`

## Reference

**Official Resources:**
- Haxe documentation: https://haxe.org/manual/
- Haxe libraries (haxelib): https://lib.haxe.org/
- Ruffle (Flash emulator): https://ruffle.rs/
- Ruffle GitHub: https://github.com/ruffle-rs/ruffle

**In This Archive:**
- `.planning/codebase/STACK.md` — Technology stack overview
- `.planning/phases/01-foundation/swf-inventory.md` — Location of existing SWFs
- `CLAUDE.md` — Project conventions and standards
- Individual game directories: May contain README, Makefile, or comments in source files

**Key Concepts:**
- `.hxml` files — Haxe build manifests (primary source of truth for build process)
- `-swf [path]` — Output location specified in .hxml
- `swfmake` — Post-compilation tool that assembles resources into final SWF
- Ruffle — WASM-based Flash emulator, plays SWF files in browser without Flash Player

---

**Created:** 2026-04-02  
**Purpose:** Ensures anyone can locate or rebuild game SWFs for the portal  
**Status:** Complete documentation for Phase 1 completion  
**Next Phase:** Phase 2 portal will load SWFs from inventory locations documented here
