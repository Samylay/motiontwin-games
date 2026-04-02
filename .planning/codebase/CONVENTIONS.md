# Coding Conventions

**Analysis Date:** 2026-04-02

## Language & Runtime

**Primary Language:** Haxe
- Version: Varies by project (compiled to ActionScript 3/Flash SWF primarily)
- File extension: `.hx`

## Naming Patterns

**Files:**
- Pascal case with .hx extension: `Api.hx`, `Element.hx`, `Game.hx`
- One class per file, matching class name exactly
- Subdirectories use lowercase: `src/el/`, `src/ev/`, `src/handler/`, `src/db/`, `src/data/`

**Functions/Methods:**
- camelCase for instance and static methods: `askInfos()`, `confirmMove()`, `playLander()`
- Inline functions use camelCase: `inline function removeFromGrid()`
- Private methods prefixed with underscore: `_Play()`, `_EndGame()`, `_force()`
- Reflection-based method dispatch uses underscore prefix: `_test()`, `_nodead()`, `_force()`, `_griffe()`

**Variables:**
- camelCase for local and member variables: `flVictory`, `minerai`, `missile`
- Boolean flags prefixed with `fl`: `flDebug`, `flVictory`, `flMinerai`, `flGhost`, `flFirstBall`
- Integer counters/IDs: `id`, `userId`, `x`, `y`, `px`, `py`
- Single-letter math variables: `x`, `y`, `vx`, `vy`, `ox`, `oy`

**Constants:**
- UPPER_CASE with underscores: `CACHE_GRID_MARGIN`, `LATENCE`, `DP_BG`, `DP_PLASMA`
- Static constants at class level: `static public var FL_DEBUG = false`
- Depth layer constants: `DP_BG`, `DP_UNDERPARTS`, `DP_BLOCK`, etc.

**Types/Typedefs:**
- Pascal case: `McText`, `Plan`, `Title`, `Coordinates`, `ElectionDialog`
- Typedef declared inline in files: `typedef Coordinates = {x: Int, y: Int}`

**Enums:**
- Pascal case enum names: `Step`, `RoomType`, `HeroId`, `SkillId`
- Enum variants in Pascal case: `Play`, `Ending`

## Code Organization

**Imports:**
- Standard imports at top of file
- Framework imports first: `import mt.bumdum.Sprite`, `import mt.bumdum.Phys`
- Local imports next: `import Module`, `import Protocol`
- Using declarations for extensions: `using Ex;`, `using Lambda;`, `using Std;`
- Type aliases for common imports: `typedef F = fight.Fighter;`, `typedef M = fight.Manager;`

**Package Structure:**
- Explicit package declarations: `package db;`, `package handler;`, `package fight;`
- Common subdirectories: `src/`, `client/src/`, `com/`, `common/`
- Data-driven modules in `data/` or `src/data/`
- Handler pattern for request processing in `handler/`

**Class Structure:**
- Comments at top for section organization: `// ------` followed by section name
- Static properties and methods grouped together
- Instance properties declared near top of class
- Related methods grouped with comment headers: `// GHOST`, `// RECEPTION`, `// ENVOIE`
- Constructor (new) comes after properties
- Methods organized by functionality with delimiter comments

**Access Modifiers:**
- `public` for externally-visible members
- `dynamic` for members that can be replaced: `dynamic public function updateNormal()`
- No explicit `private` keyword typically used for internal functions
- `@:optional` metadata for optional fields in typedefs

**Static Initialization:**
- Static initialization blocks used: `static var _init_ = init();`
- Static var assignments for lazy initialization

## Method Design

**Parameters:**
- Explicit type declarations required: `function play(x:Int, y:Int)` or `function play(x,y)` without types
- Nullable parameters with `?`: `?itemId:Int`, `?shopItems:Array<Int>`
- Optional parameters at end of signature

**Return Values:**
- Explicit return type annotations common: `function getPos() : {x:Float, y:Float}`
- Void return type explicit for side-effect functions
- Early returns used for validation: `if(condition) return;`

**Comments:**
- French comments appear throughout: `// Appel au demarrage du jeu`, `// Attend la reception`
- Block comments with delimiter lines: `// ------` and `//*`
- Commented-out code preserved in-place: `/*`, `//trace()`, `/* commented section */`
- Inline comments for intent: `// EMULATION PARTIE SERVEUR`, `// TODO`, `// HACK`

**Error Handling:**
- Try-catch blocks for external calls: `try flash.external.ExternalInterface.call(...) catch (e:Dynamic) {}`
- Exception throws with descriptive messages: `throw "Decode CRC error : "+str`
- Stack trace logging: `trace(haxe.Stack.exceptionStack().join("\n"))`
- Silent catch patterns for non-critical external calls

**Logging:**
- `trace()` function for debugging output
- Conditional trace statements: `//trace(...)` for disabled debug logs
- Stack traces via `haxe.Stack.exceptionStack()`
- No structured logging framework detected

## Haxe-Specific Conventions

**Type System:**
- Dynamic typing used selectively: `?val:Dynamic`, `catch (e:Dynamic)`
- Null-safe types: `SNull<SInt>`, `SNull<SString<256>>`
- Type aliases for brevity: `typedef McText = {>flash.MovieClip, field:flash.TextField}`

**Metadata/Annotations:**
- Build-time metadata: `@:build(ods.Data.build(...))`
- Native naming: `@:native("_RoomType")`
- Runtime bitmap resources: `@:bitmap("gfx/img/sprites.png")`
- Inline directive: `@:inline`

**Reflection:**
- Method dispatch via reflection: `Reflect.field(this, "_" + s.id)`
- Type inspection: `Type.createEnumIndex()`, `Type.getInstanceFields()`
- Dynamic function assignment: `untyped update = updateGhost`

**Conditionals:**
- Compiler conditionals for build variants: `#if prod`, `#else`, `#end`
- Platform-specific code: `#if js`, `#end`
- Debug vs. production code paths

**Collections:**
- Array literals: `Array<Int>`, `Array<Block>`
- Hash/Map types: `Hash<Bool>`, `IntHash<Int>`, `StringMap<T>`
- List type: `List<HomeUpgradeReqs>`

## Code Style Details

**Spacing:**
- Two spaces used for indentation (inferred from source)
- Brace style: opening brace on same line `class Name {//}`
- Comment-based closing: `//{` at end for bracket matching

**String Handling:**
- Double quotes for strings: `"baseNiveaux"`, `"game_add_mineral"`
- String concatenation with `+`: `"ERROR: "+str`, `Std.string(e)`

**Control Flow:**
- Ternary operator: `c == 0 ? sx=-1 : ...`
- Switch with case statements: `switch(r)`, `case _Confirm:`
- While loops for iteration: `while(g.process())`
- For-each loops: `for(x in 0...ma*2)`, `for(id in shopItems)`

**Type Checking:**
- Runtime type checking: `Type.createEnumIndex()`, `Reflect.field()`
- Assert/validation patterns: `throw` with descriptive message
- Enum pattern matching in switch statements

## Standards & Tools

**Build System:**
- Haxe Markup Language (HXML) configuration files: `.hxml`
- SWF output for Flash targets
- Compiler flags: `-swf`, `-cp`, `-main`, `--flash-strict`
- Build resources via `-resource`

**Linting/Formatting:**
- No formal linter configuration detected (`.eslintrc`, `.prettierrc`, etc. absent)
- No automated formatter in use

**Version Control:**
- Git-based project (`/home/samy/Documents/motiontwin-games/.git`)
- Multiple game projects in monorepo structure

---

*Convention analysis: 2026-04-02*
