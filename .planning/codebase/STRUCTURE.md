# Codebase Structure

**Analysis Date:** 2026-04-02

## Directory Layout

```
motiontwin-games/
├── [GameName]/              # Individual game project directory
│   ├── src/                 # Source code (Haxe files)
│   │   ├── db/             # Database models and persistence
│   │   ├── data/           # Domain objects and enumerations
│   │   ├── handler/        # Action handlers and business logic
│   │   ├── com/            # Common utilities and protocol definitions
│   │   ├── tools/          # Tool-specific utilities
│   │   └── [Game].hx       # Core classes and entry points
│   ├── xml/                # Game configuration (multi-language)
│   │   ├── en/             # English content
│   │   ├── fr/             # French content
│   │   ├── de/             # German content
│   │   └── es/             # Spanish content
│   ├── fla/                # Flash Designer source files (SWF)
│   ├── assets/             # Graphics, audio, and binary assets
│   ├── gfx/                # Graphics resources
│   ├── data/               # Pre-computed or generated data
│   ├── www/                # Web-related files or deployment config
│   └── client/             # Client-side specific code
├── libs-haxe2/             # Shared Haxe 2 libraries (mt namespace)
├── libs-haxe3/             # Shared Haxe 3 libraries (mt namespace)
├── TwinoidGoals/           # Achievement/goal data for Twinoid integration
├── .planning/              # GSD planning and analysis documents
│   └── codebase/           # Architecture and structure documentation
├── README.md               # Project overview
└── LICENSE.txt             # Creative Commons attribution license
```

## Directory Purposes

**[GameName]:**
- Purpose: Root directory for a single game project (Hordes, Mush, DinoRPG, etc.)
- Contains: All source, assets, and configuration for that game
- Key files: `src/`, `xml/`, `fla/`, `assets/`

**src/:**
- Purpose: All Haxe/ActionScript source code
- Contains: Classes, modules, entry points
- Key subdirectories: `db/`, `data/`, `handler/`, `com/`, `tools/`

**src/db/:**
- Purpose: Database entity models
- Contains: Haxe classes representing persistent game entities (Building, User, Item, CityBuilding, etc.)
- Naming: CamelCase, singular names (Building.hx, not Buildings.hx)

**src/data/:**
- Purpose: Domain objects and immutable data structures
- Contains: Game-specific objects like Drop, Explo, Objective, Guardians
- Naming: CamelCase, entity names

**src/handler/:**
- Purpose: Action handlers implementing game mechanics
- Contains: Classes ending in "Actions" (CityActions.hx, ExploActions.hx, ToolActions.hx)
- Pattern: Static methods that implement game rules and state transitions

**src/com/:**
- Purpose: Common utilities and protocol definitions
- Contains: Shared classes, protocol enums, utility methods
- Examples: Common.hx, Protocol.hx, Protocole.hx

**src/tools/:**
- Purpose: Tool-specific utilities and helpers
- Contains: Utility classes for specific subsystems (BuildingTool, ExploTool, Utils)

**xml/:**
- Purpose: Game content and configuration in XML format
- Contains: Multi-language content directories
- Structure: One XML file per content type (buildings.xml, items.xml, help.xml, etc.)

**xml/[lang]/:**
- Purpose: Language-specific content
- Contains: Translated game content and localized strings
- Naming: Follows ISO language codes (en, fr, de, es)
- Key files: buildings.xml, items.xml, help.xml, books.xml, drop_list.xml, cityUpgrades.xml, heroUpgrades.xml

**fla/:**
- Purpose: Flash Designer source files and compiled SWF assets
- Contains: Flash Professional project files (.fla), compiled Flash movies (.swf)
- Subdirectories: Organized by content type or UI section

**assets/:**
- Purpose: Game runtime assets (images, sounds, metadata)
- Contains: PNG sprites, JSON metadata, audio files, compiled Flash resources
- Examples: `Rockfaller/assets/`, `MonsterHotel/assets/`

**gfx/:**
- Purpose: Graphics resources
- Contains: Image files organized by content type
- Examples: `DinoRPG/gfx/`, `Arkadeo/games/*/gfx/`

**data/:**
- Purpose: Pre-computed or generated game data
- Contains: Level data, game balancing information, procedural generation
- Examples: `Rockfaller/data/levels/`, `Mush/data/`, `Hordes/ods/` (OpenDocument spreadsheets)

**www/:**
- Purpose: Web deployment configuration and static files
- Contains: HTML pages, deployment manifests, or server-side integration
- Examples: `Hordes/www/`, `Mush/www/`

**client/:**
- Purpose: Client-side specific code and assets
- Contains: Browser-facing code, UI rendering, local state management
- Examples: `Alphabounce/client/src/`, `Rockfaller/client/`

**libs-haxe2/ and libs-haxe3/:**
- Purpose: Shared Motion Twin libraries for Haxe 2 and Haxe 3 respectively
- Contains: Reusable code under `mt.*` namespace (mt.deepnight, mt.bumdum, mt.flash, etc.)
- Usage: Imported by games via `import mt.*` statements

**TwinoidGoals/:**
- Purpose: Achievement and goal definitions for the Twinoid platform
- Contains: Per-game achievement data files
- Examples: `TwinoidGoals/hordes/`, `TwinoidGoals/mush/`, `TwinoidGoals/dinorpg/`

## Key File Locations

**Entry Points:**
- `Uppercup/src/Main.hx`: Main entry point initializing Flash stage and game loop
- `[Game]/src/[Game].hx`: Core game class (pattern varies by game)
- `[Game]/client/src/Api.hx`: Client API for browser-based games (e.g., Alphabounce/client/src/Api.hx)

**Configuration:**
- `[Game]/xml/[lang]/const.xml`: Game constants and metadata
- `[Game]/src/XmlData.hx`: Central data loader and cache manager
- `[Game]/src/Common.hx`: Type definitions for common structures

**Core Logic:**
- `Hordes/src/Building.hx`: Example domain object with business logic
- `Hordes/src/handler/CityActions.hx`: Example action handler
- `Hordes/src/XmlData.hx`: Example XmlData implementation

**Testing:**
- Not detected - no test directories found in archive

## Naming Conventions

**Files:**
- `[Class].hx`: Haxe class files (CamelCase, singular)
- `[Type].hx`: ActionScript classes (CamelCase)
- `buildings.xml`: Configuration content (lowercase, plural or singular)
- `lang.[lang].xml`: Language-specific files (lowercase, dot-separated)

**Directories:**
- `db/`: Database models (lowercase)
- `data/`: Domain data (lowercase)
- `handler/`: Action handlers (lowercase)
- `com/`: Common code (lowercase)
- `tools/`: Utilities (lowercase)
- `xml/[lang]/`: Language codes (ISO 639-1: en, fr, de, es)

**Classes:**
- Database models: Singular entity names (Building, User, Tool)
- Handlers: [Domain]Actions pattern (CityActions, ExploActions, ToolActions)
- Utilities: [Function]Tool or [Function]Utils (BuildingTool, ExploTool)
- Main classes: Game, Api, XmlData, Common
- Typedefs: CamelCase with Type suffix or descriptive name (Coordinates, ElectionDialog, HomeUpgrade)

**Functions and Methods:**
- camelCase starting with verb (doAction, getBuildingByKey, print, getParent)
- Static methods for utilities and handlers
- Instance methods for domain objects

## Where to Add New Code

**New Game Feature (e.g., new building type, tool, action):**
- Primary code: `[Game]/src/handler/[Domain]Actions.hx` for action logic
- Data model: `[Game]/src/data/[Entity].hx` if new domain object needed
- Configuration: `[Game]/xml/[lang]/buildings.xml` (or equivalent XML file)
- Example: To add a building, define in handler, add to Buildings enumeration in data/, add XML entries per language

**New Game Entry (archived game source):**
- Create: `[GameName]/` directory at repository root
- Structure: Follow existing pattern with `src/`, `xml/`, `fla/`, `assets/` subdirectories
- Source code: Haxe files in `src/` with layer organization (db/, data/, handler/, com/)
- Configuration: XML files with per-language content in `xml/[lang]/`

**Shared Library Code (both Haxe 2 and 3):**
- Haxe 2: `libs-haxe2/mt/[module]/`
- Haxe 3: `libs-haxe3/mt/[module]/`
- Namespace: All shared code under `mt.*` (mt.deepnight, mt.bumdum, mt.flash, etc.)
- Usage: Games import via `import mt.deepnight.Lib;` or similar

**Utilities and Helpers:**
- Game-specific: `[Game]/src/tools/[Function]Tool.hx` or `[Game]/src/com/[Function].hx`
- Shared: `libs-haxe[2|3]/mt/[category]/[Function].hx`
- Imports: Use specific imports or import entire modules

**Configuration and Data:**
- Game content: `[Game]/xml/[lang]/[content].xml` for each language
- Constants: `[Game]/xml/[lang]/const.xml`
- Structured data: Keep parallel XML files per language
- Location: All XML goes in `xml/` directory, organized by language subdirectory

## Special Directories

**fla/:**
- Purpose: Flash Designer source files
- Generated: Yes (compiled to SWF)
- Committed: Yes (sources preserved for archival)
- Content: Flash Professional projects with animations, sprites, UI layouts

**ods/ (e.g., Hordes/ods/):**
- Purpose: OpenDocument spreadsheets for game design and balancing
- Generated: No (manually created design documents)
- Committed: Yes (for reference)

**.planning/codebase/:**
- Purpose: GSD architecture and structure documentation
- Generated: Yes (by gsd:map-codebase command)
- Committed: Yes

---

*Structure analysis: 2026-04-02*
