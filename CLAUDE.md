<!-- GSD:project-start source:PROJECT.md -->
## Project

**Motion Twin Games Portal**

A local web portal that lists all ~25 Motion Twin Flash games from this archive and lets you launch and play them in the browser. Games that can run client-side are playable via a Flash emulator (Ruffle); server-dependent multiplayer games are listed but marked as unavailable until backends exist.

**Core Value:** You can open one page, see every game, click one, and play it.

### Constraints

- **Tech stack:** Portal is plain HTML/CSS/JS — no build toolchain for the portal itself (keep it simple, open with a browser)
- **Ruffle:** Must be embedded locally (no CDN dependency for offline use)
- **SWF availability:** Some games may not have pre-built SWFs; those need to be compiled first or skipped
- **Compatibility:** Ruffle does not support 100% of ActionScript — some games may not work despite best efforts
<!-- GSD:project-end -->

<!-- GSD:stack-start source:codebase/STACK.md -->
## Technology Stack

## Languages
- Haxe 2/3 - Client-side Flash/SWF games (primary language for game development)
- ActionScript 3 (AS3) - Legacy Flash development for some games (`*.as` files across projects)
- XML - Data configuration and game assets (goals, texts, levels)
- SQL - Database schema and data storage (MySQL format in `Pioupiouz/levels/levels.sql`)
- HTML/JavaScript - Web integration layer for Flash embedding
- CSS - Styling for web pages and design files
- Makefiles - Build automation
## Runtime
- Flash Player - Primary runtime for compiled SWF files
- SWF (Shockwave Flash) - Binary format for compiled games
- Web Browser - Flash Player plugin host environment
- Haxelib (Haxe library manager)
- Manual library inclusion via `-cp` (classpath) entries in `.hxml` files
- No package.json or npm configuration detected
## Frameworks
- Haxe - Compiled language targeting Flash/SWF (`*.hx` source files)
- Flash Standard Library - Built-in Flash APIs for graphics, sound, networking
- `format` library - Data format handling (referenced in 24+ `.hxml` files)
- Haxe Compiler - Compiles `.hx` source code to `.swf` files
- Makefile - Build automation (e.g., `Alphabounce/client/Makefile`)
- `swfmake` - Post-compilation SWF assembly tool (56+ projects use this)
- `obfu9` - SWF obfuscation/optimization tool (observed in `Mush/clients/iso/iso.hxml`)
- Custom Motion Twin libraries located in `libs-haxe2/` and `libs-haxe3/`:
- Not detected - Games built for direct Flash execution
## Key Dependencies
- `haxe.Http` - HTTP client for server communication (API calls via XMLHttpRequest)
- `haxe.Unserializer` / `haxe.Serializer` - Binary serialization for network protocols
- `haxe.Timer` - Asynchronous timer and delay functions
- `flash.external.ExternalInterface` - JavaScript-Flash bridge communication (used in `Alphabounce/client/src/Api.hx`)
- `flash.SharedObject` - Local persistent storage (SWF local cache)
- `Xml` / `haxe.xml.Fast` - XML parsing for game data
- `flash.display.*` - Display list and rendering
- `flash.media.Sound` - Audio playback
- Sound files embedded in SWF resources or external FLA (Flash authoring files)
- Custom `Protocol.hx` files - Game-specific communication protocols defined per project
- ODS (OpenDocument Spreadsheet) data builder - Macro-based data loading from spreadsheets
## Configuration
- Flash variables (flashVars) - Configuration passed from HTML to SWF (e.g., `lang=fr`)
- Compile-time conditionals using `-D` flags in `.hxml`:
- `.hxml` files (Haxe build manifest) - Primary build configuration
- `prod.hxml` - Production build configuration (separate from debug builds)
- FLA files (Flash authoring) - Design and animation source
- `swfmake.xml` - SWF resource assembly configuration
- Endpoint: `/play/intercom` - Standard API endpoint for all game clients
- Protocol: XML-wrapped serialized data over HTTP POST
- Fallback retry logic with 10 attempts and 60-second timeout
## Platform Requirements
- Haxe compiler (2.x or 3.x depending on project)
- Flash authoring tools (for FLA files with Adobe Flash Professional or equivalent)
- ODS spreadsheets for data definition
- Standard Unix tools (make, cp)
- Flash Player plugin (8-11 version range based on compilation targets):
- Modern web browser with Flash Player plugin installed
- MySQL database backend (evidenced by SQL schema files)
## Project Structure Overview
<!-- GSD:stack-end -->

<!-- GSD:conventions-start source:CONVENTIONS.md -->
## Conventions

## Language & Runtime
- Version: Varies by project (compiled to ActionScript 3/Flash SWF primarily)
- File extension: `.hx`
## Naming Patterns
- Pascal case with .hx extension: `Api.hx`, `Element.hx`, `Game.hx`
- One class per file, matching class name exactly
- Subdirectories use lowercase: `src/el/`, `src/ev/`, `src/handler/`, `src/db/`, `src/data/`
- camelCase for instance and static methods: `askInfos()`, `confirmMove()`, `playLander()`
- Inline functions use camelCase: `inline function removeFromGrid()`
- Private methods prefixed with underscore: `_Play()`, `_EndGame()`, `_force()`
- Reflection-based method dispatch uses underscore prefix: `_test()`, `_nodead()`, `_force()`, `_griffe()`
- camelCase for local and member variables: `flVictory`, `minerai`, `missile`
- Boolean flags prefixed with `fl`: `flDebug`, `flVictory`, `flMinerai`, `flGhost`, `flFirstBall`
- Integer counters/IDs: `id`, `userId`, `x`, `y`, `px`, `py`
- Single-letter math variables: `x`, `y`, `vx`, `vy`, `ox`, `oy`
- UPPER_CASE with underscores: `CACHE_GRID_MARGIN`, `LATENCE`, `DP_BG`, `DP_PLASMA`
- Static constants at class level: `static public var FL_DEBUG = false`
- Depth layer constants: `DP_BG`, `DP_UNDERPARTS`, `DP_BLOCK`, etc.
- Pascal case: `McText`, `Plan`, `Title`, `Coordinates`, `ElectionDialog`
- Typedef declared inline in files: `typedef Coordinates = {x: Int, y: Int}`
- Pascal case enum names: `Step`, `RoomType`, `HeroId`, `SkillId`
- Enum variants in Pascal case: `Play`, `Ending`
## Code Organization
- Standard imports at top of file
- Framework imports first: `import mt.bumdum.Sprite`, `import mt.bumdum.Phys`
- Local imports next: `import Module`, `import Protocol`
- Using declarations for extensions: `using Ex;`, `using Lambda;`, `using Std;`
- Type aliases for common imports: `typedef F = fight.Fighter;`, `typedef M = fight.Manager;`
- Explicit package declarations: `package db;`, `package handler;`, `package fight;`
- Common subdirectories: `src/`, `client/src/`, `com/`, `common/`
- Data-driven modules in `data/` or `src/data/`
- Handler pattern for request processing in `handler/`
- Comments at top for section organization: `// ------` followed by section name
- Static properties and methods grouped together
- Instance properties declared near top of class
- Related methods grouped with comment headers: `// GHOST`, `// RECEPTION`, `// ENVOIE`
- Constructor (new) comes after properties
- Methods organized by functionality with delimiter comments
- `public` for externally-visible members
- `dynamic` for members that can be replaced: `dynamic public function updateNormal()`
- No explicit `private` keyword typically used for internal functions
- `@:optional` metadata for optional fields in typedefs
- Static initialization blocks used: `static var _init_ = init();`
- Static var assignments for lazy initialization
## Method Design
- Explicit type declarations required: `function play(x:Int, y:Int)` or `function play(x,y)` without types
- Nullable parameters with `?`: `?itemId:Int`, `?shopItems:Array<Int>`
- Optional parameters at end of signature
- Explicit return type annotations common: `function getPos() : {x:Float, y:Float}`
- Void return type explicit for side-effect functions
- Early returns used for validation: `if(condition) return;`
- French comments appear throughout: `// Appel au demarrage du jeu`, `// Attend la reception`
- Block comments with delimiter lines: `// ------` and `//*`
- Commented-out code preserved in-place: `/*`, `//trace()`, `/* commented section */`
- Inline comments for intent: `// EMULATION PARTIE SERVEUR`, `// TODO`, `// HACK`
- Try-catch blocks for external calls: `try flash.external.ExternalInterface.call(...) catch (e:Dynamic) {}`
- Exception throws with descriptive messages: `throw "Decode CRC error : "+str`
- Stack trace logging: `trace(haxe.Stack.exceptionStack().join("\n"))`
- Silent catch patterns for non-critical external calls
- `trace()` function for debugging output
- Conditional trace statements: `//trace(...)` for disabled debug logs
- Stack traces via `haxe.Stack.exceptionStack()`
- No structured logging framework detected
## Haxe-Specific Conventions
- Dynamic typing used selectively: `?val:Dynamic`, `catch (e:Dynamic)`
- Null-safe types: `SNull<SInt>`, `SNull<SString<256>>`
- Type aliases for brevity: `typedef McText = {>flash.MovieClip, field:flash.TextField}`
- Build-time metadata: `@:build(ods.Data.build(...))`
- Native naming: `@:native("_RoomType")`
- Runtime bitmap resources: `@:bitmap("gfx/img/sprites.png")`
- Inline directive: `@:inline`
- Method dispatch via reflection: `Reflect.field(this, "_" + s.id)`
- Type inspection: `Type.createEnumIndex()`, `Type.getInstanceFields()`
- Dynamic function assignment: `untyped update = updateGhost`
- Compiler conditionals for build variants: `#if prod`, `#else`, `#end`
- Platform-specific code: `#if js`, `#end`
- Debug vs. production code paths
- Array literals: `Array<Int>`, `Array<Block>`
- Hash/Map types: `Hash<Bool>`, `IntHash<Int>`, `StringMap<T>`
- List type: `List<HomeUpgradeReqs>`
## Code Style Details
- Two spaces used for indentation (inferred from source)
- Brace style: opening brace on same line `class Name {//}`
- Comment-based closing: `//{` at end for bracket matching
- Double quotes for strings: `"baseNiveaux"`, `"game_add_mineral"`
- String concatenation with `+`: `"ERROR: "+str`, `Std.string(e)`
- Ternary operator: `c == 0 ? sx=-1 : ...`
- Switch with case statements: `switch(r)`, `case _Confirm:`
- While loops for iteration: `while(g.process())`
- For-each loops: `for(x in 0...ma*2)`, `for(id in shopItems)`
- Runtime type checking: `Type.createEnumIndex()`, `Reflect.field()`
- Assert/validation patterns: `throw` with descriptive message
- Enum pattern matching in switch statements
## Standards & Tools
- Haxe Markup Language (HXML) configuration files: `.hxml`
- SWF output for Flash targets
- Compiler flags: `-swf`, `-cp`, `-main`, `--flash-strict`
- Build resources via `-resource`
- No formal linter configuration detected (`.eslintrc`, `.prettierrc`, etc. absent)
- No automated formatter in use
- Git-based project (`/home/samy/Documents/motiontwin-games/.git`)
- Multiple game projects in monorepo structure
<!-- GSD:conventions-end -->

<!-- GSD:architecture-start source:ARCHITECTURE.md -->
## Architecture

## Pattern Overview
- Each game is a self-contained project with independent source code
- Heavy use of Haxe language (with ActionScript fallback) for cross-platform compilation to Flash/JavaScript
- Data-driven design using XML configuration files for game content
- Clear separation between source code, data, and assets
- Modular architecture with distinct layers (database models, business logic, common utilities)
## Layers
- Purpose: Define persistent data structures and entity models for game state
- Location: `[game]/src/db/` (e.g., `Hordes/src/db/`, `Mush/src/db/`)
- Contains: Classes representing database entities (Building, User, Item, etc.)
- Depends on: Core types and data structures
- Used by: Handler/business logic layer
- Purpose: Game-specific domain objects and enumerations
- Location: `[game]/src/data/` (e.g., `Hordes/src/data/`, `Mush/src/data/`)
- Contains: Game objects like Drop, Explo, Building, Tool, Objective
- Depends on: Type definitions and common utilities
- Used by: Business logic and handlers
- Purpose: Implement game mechanics, state transitions, and action processing
- Location: `[game]/src/handler/` (e.g., `Hordes/src/handler/`)
- Contains: Action handlers (CityActions, ExploActions, ToolActions, UserActions, etc.)
- Depends on: Database models, data objects, common utilities
- Used by: API/Protocol layer
- Purpose: Shared functionality, type definitions, cross-cutting utilities
- Location: `[game]/src/com/` (e.g., `Hordes/src/com/`) and `[game]/src/tools/`
- Contains: Common classes, protocol definitions, utilities
- Depends on: Core language features
- Used by: All layers
- Purpose: Store game content, balancing data, localization
- Location: `[game]/xml/[lang]/` (e.g., `Hordes/xml/en/buildings.xml`)
- Contains: Game configuration in XML format (buildings, items, upgrades, localized strings)
- Depends on: None (purely data)
- Used by: Data initialization and runtime systems
- Purpose: Graphics, sounds, and Flash resources
- Location: `[game]/fla/`, `[game]/assets/`, `[game]/gfx/`
- Contains: SWF files, PNG images, audio files
- Depends on: None (binary assets)
- Used by: Rendering/display system
## Data Flow
- Centralized through XmlData static members (buildings, tools, jobs, etc.)
- Handler layer manages mutable state transitions
- Database models persist changes to underlying storage
## Key Abstractions
- Purpose: Central configuration and data loader for game content
- Examples: `Hordes/src/XmlData.hx`, `Mush/src/XmlData.hx`
- Pattern: Static class that loads, parses, and caches XML data on startup; provides getter methods for all game entities
- Purpose: Encapsulate game action logic and state modifications
- Examples: `Hordes/src/handler/CityActions.hx`, `Hordes/src/handler/ExploActions.hx`
- Pattern: Static methods that receive action parameters, validate, apply effects, return results
- Purpose: Represent in-game entities with behavior
- Examples: `Hordes/src/Building.hx`, `Hordes/src/Horde.hx`, `Hordes/src/Job.hx`
- Pattern: Classes with properties and helper methods for game logic queries
- Purpose: Lightweight data containers for configuration and messages
- Examples: `Common.hx` with Coordinates, ElectionDialog, HomeUpgrade typedefs
- Pattern: Haxe typedefs for structured data without class overhead
## Entry Points
- Location: `[game]/src/Main.hx` (e.g., `Uppercup/src/Main.hx`) or variant Game.hx
- Triggers: Application startup
- Responsibilities: Initialize Flash stage, set up event listeners, start game loop, initialize core systems
- Location: `[game]/client/src/Api.hx` (browser-facing games)
- Triggers: Player interactions, server requests
- Responsibilities: Serialize actions to server, deserialize responses, manage client-side state
- Location: `[game]/src/XmlData.hx`
- Triggers: Early in application startup
- Responsibilities: Parse all XML configuration files, build in-memory data structures, validate configuration
- Location: `[game]/src/handler/[Domain]Actions.hx`
- Triggers: Server requests or client actions
- Responsibilities: Process specific game actions, update game state, validate rules
## Error Handling
- Initialization code wrapped in try-catch (e.g., `XmlData.init()`)
- Errors logged to `db.Error` class for audit trail
- Stack traces captured and stored via `haxe.Stack.exceptionStack()`
- Debug output via `neko.Lib.print()` or equivalent
## Cross-Cutting Concerns
<!-- GSD:architecture-end -->

<!-- GSD:workflow-start source:GSD defaults -->
## GSD Workflow Enforcement

Before using Edit, Write, or other file-changing tools, start work through a GSD command so planning artifacts and execution context stay in sync.

Use these entry points:
- `/gsd:quick` for small fixes, doc updates, and ad-hoc tasks
- `/gsd:debug` for investigation and bug fixing
- `/gsd:execute-phase` for planned phase work

Do not make direct repo edits outside a GSD workflow unless the user explicitly asks to bypass it.
<!-- GSD:workflow-end -->



<!-- GSD:profile-start -->
## Developer Profile

> Profile not yet configured. Run `/gsd:profile-user` to generate your developer profile.
> This section is managed by `generate-claude-profile` -- do not edit manually.
<!-- GSD:profile-end -->
