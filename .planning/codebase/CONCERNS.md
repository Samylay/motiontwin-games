# Codebase Concerns

**Analysis Date:** 2026-04-02

## Flash/Haxe Platform Obsolescence

**Flash Player End-of-Life:**
- Issue: Entire codebase targets Adobe Flash (2001-2015), which has been deprecated since 2020 and removed from browsers by 2021
- Files: All `*.hx`, `*.mt`, `*.as` files across all game directories
- Impact: Games cannot run in modern browsers; no active execution environment; security patches unavailable; no future compatibility
- Fix approach: Complete rewrite required to target modern platforms (HTML5/Canvas, WebGL, or native frameworks)

**Haxe Version Fragmentation:**
- Issue: Codebase uses both Haxe 2 and Haxe 3 (separate `libs-haxe2/` and `libs-haxe3/` directories with duplicate implementations)
- Files: `libs-haxe2/`, `libs-haxe3/`, duplicated classes like `mt/pix/Element.hx` in both
- Impact: Maintenance burden; code duplication; inconsistent bug fixes; both versions are deprecated (current is Haxe 4.x)
- Fix approach: Consolidate to single modern Haxe version or migrate off Haxe entirely

## Critical Transformation Matrix Bugs

**Sprite Flip/Rotation Alignment Bug:**
- Issue: Matrix transformations (flip and rotate) only work correctly when frameAlignX and frameAlignY are both 0.5
- Files: `libs-haxe3/mt/pix/Element.hx` (lines 187-189), `libs-haxe2/mt/pix/Element.hx` (lines 189-191)
- Code: 
  ```haxe
  if( swapX ) m.scale( -1, 1);      // BUG : WORK ONLY WITH ALIGN 0.5
  if( swapY ) m.scale( 1, -1);      // BUG : WORK ONLY WITH ALIGN 0.5
  if( fr.rot != null ) m.rotate(fr.rot); // BUG : WORK ONLY WITH ALIGN 0.5
  ```
- Impact: Sprites with non-standard alignment values will render incorrectly when flipped or rotated; visual glitches in affected games
- Safe modification: Apply alignment offset before scale/rotate operations, or recalculate matrix origin

**Color Enum Conversion Disabled:**
- Issue: Critical `fromEnum()` function for converting StandardColors enum is commented out with multiple warning markers
- Files: `libs-haxe3/mt/Color.hx` (line 399)
- Code:
  ```haxe
  //@:from public static inline function fromEnum(cenum:StandardColors) { 
    // !!!!!!!!!!! TODO BUG !!!!!!!!!!!!!!!!!
    // Function body commented out
  //}
  ```
- Impact: Cannot convert color enums to ColorCode; workaround may exist but not documented; affects UI color handling
- Fix approach: Investigate why function was disabled; fix underlying issue or provide alternative color conversion API

## Fragile Large Components

**TeacherStory Manager (8,898 lines):**
- Files: `TeacherStory/client/src/Manager.hx`
- Why fragile: Monolithic class handling all game state, rendering, UI, physics, sound, animations, and game logic; single point of failure
- Safe modification: Extract subsystems (RenderManager, SoundManager, GameLogicController, UIController) before making changes
- Test coverage: No test files detected for this component

**MonsterHotel Game (4,343 lines):**
- Files: `MonsterHotel/client/src/Game.hx`
- Why fragile: Core game loop and state combined; affects multiple dependent systems
- Safe modification: Use feature flag approach; test locally with game client before deployment

**Hordes ToolActions (3,238 lines):**
- Files: `Hordes/src/handler/ToolActions.hx`
- Why fragile: Complex tool interaction logic with 35+ tool-specific actions; no clear separation by tool type
- Safe modification: Add integration tests for each tool action before refactoring logic paths

**Hordes CityActions (2,965 lines):**
- Files: `Hordes/src/handler/CityActions.hx`
- Why fragile: Dense game rule implementation; state modifications spread throughout file
- Safe modification: Extract rule validators into separate service before modifying conditions

## Unfinished/Incomplete Features

**Unimplemented Color Conversion:**
- Issue: Color enum conversion explicitly disabled with urgent TODO/BUG markers
- Files: `libs-haxe3/mt/Color.hx` (lines 399-403)
- Blocks: Games requiring dynamic color lookup from enum values

**Incomplete Gamepad Support:**
- Issue: Gamepad implementation notes "add more support here" with TODO
- Files: `libs-haxe3/mt/flash/GamePad.hx` (line 69)
- Impact: Gamepad functionality incomplete; only minimal support implemented

**Android Soft Keys Not Supported:**
- Issue: Key handler explicitly marks soft key support as TODO
- Files: `libs-haxe3/mt/flash/Key.hx` (line 133)
- Code: `if( code>1000 ) // TODO support for soft keys (Android)`
- Impact: Android games cannot properly handle soft keyboard events

**Unused Debug Flags Scattered Across Codebase:**
- Issue: 50+ games have FL_DEBUG or DEBUG flags that are enabled/disabled but inconsistently used
- Files: Multiple across KadoKado/Games (Kinker Surprise, Cyclopean, Chocomouche, Atlanteine, etc.)
- Example: `KadoKado/Games/Chocomouche/src/Game.hx` (line 23): `public static var FL_DEBUG = true ;`
- Impact: Debug code may be active in production builds; inconsistent logging makes debugging difficult

## Known Bugs and Workarounds

**Diagonal Selection Bug (Kinker Surprise):**
- Files: `KadoKado/Games/Kinker Surprise/src/Game.hx` (line 1103)
- Comment: `// X BUG SELECT DIGONALE`
- Impact: Diagonal selection logic broken; unclear workaround

**Layout Invalidation Not Implemented:**
- Files: `libs-haxe3/mt/ui/layout/ElementStack.hx` (line 50)
- Issue: Parent layout invalidation on child changes not implemented
- Impact: Layout may not update properly when element stack is modified

**Dictionary Loss in Huffman Compression:**
- Files: `libs-haxe2/mt/kiroukou/compress/Huffman.hx` (line 8)
- Issue: Static dictionaries not optimized; "out of dictionary" characters not handled
- Code: `//TODO, static dictionnaries to optimise compression and avoid the headers need`
- Impact: Compression less efficient than possible; larger asset files

**Particle Cleanup Performance Issue:**
- Files: `libs-haxe3/mt/deepnight/HParticle.hx` (line 112)
- Issue: No efficient method to retrieve destroyed particles; linear search required
- Code: `// TODO: find a faster way to retrieve destroyed particles`
- Impact: Performance degrades with many particles

**Memory Pool Not Fixed:**
- Files: `libs-haxe3/mt/motion/Tweener.hx` (line 66)
- Issue: Object pooling broken for tweens
- Code: `//TODO fix the poool`
- Impact: Memory fragmentation; garbage collection pressure

**Tool Identification Bug (Hordes):**
- Files: `Hordes/src/handler/CityActions.hx` (line 2115)
- Issue: `rep.id` transformed to `rep.toolId` with TODO to report as bug
- Impact: Tool identification may fail in certain contexts

## Architectural Concerns

**Signal/Macro System Warnings:**
- Files: `libs-haxe3/mt/signal/macros/SignalBuilder2.hx` (lines 272, 282)
- Issue: Multiple HACK comments with warning markers about implementation
- Code: `//WARNING : HACK!!!!!!`
- Impact: Signal system may have unknown side effects; macro-based approach fragile to Haxe version changes

**Game State Consistency Issues:**
- Files: Multiple across Hordes backend (`Cron.hx`, `User.hx`, `Tool.hx`, `GhostReward.hx`)
- Issue: 15+ TODO comments about state synchronization, notification messaging, and edge cases
- Examples:
  - `GhostReward.hx` (line 40): `throw "Can't win rewards when user is dead !"; // TODO : attention, à tester !!`
  - `User.hx` (line 143): `public var bonus : SInt;//TODO check that...`
  - `Tool.hx` (line 232): `// XXX vérifier s'il n'y a pas de conflits avec le isBroken en base...`
- Impact: State transitions may produce inconsistent user data; edge cases untested

**Optimization Markers Throughout Codebase:**
- 20+ TODO comments about optimization opportunities never implemented
- Files: `Hordes/src/handler/GhostActions.hx`, `Hordes/src/handler/ToolActions.hx`, `Hordes/src/db/User.hx`
- Examples: 
  - `GhostActions.hx` (line 60): `// TODO : à optimiser ?`
  - `User.hx` (line 2309): `// TODO à optimiser ?`
  - `CityActions.hx` (line 2281): `// TODO : à optimiser ?`
- Impact: Performance not optimized; potential scaling bottlenecks

## Data Format Concerns

**Incomplete/Placeholder Data:**
- Issue: Multiple game data files contain TODO placeholders instead of actual content
- Files: 
  - `Hordes/xml/en/tools.xml` (lines 1030, 1214, 1846): Tool descriptions marked "TODO"
  - `Hordes/xml/fr/books.xml` (line 5): Book author "TODO"
  - `Hordes/xml/*/outside_buildings.xml` (line 455): Building name "[TODO] Le Corbeau Sportif"
  - `Hordes/xml/*/cityUpgrades.xml` (lines 20-21): City upgrade description "TODO"
- Impact: Game content incomplete; players see placeholder text; affects game experience

**Localization Strings Incomplete:**
- Files: `libs-haxe3/mt/deepnight/deprecated/T.hx` (lines 256, 262)
- Issue: String translation system marks missing translations as "TODO" value
- Impact: Some game text displays "TODO" instead of proper localization

## Security and Access Control

**Unsafe Request Validation:**
- Files: `Hordes/src/handler/XmlActions.hx` (line 317)
- Code: `if( !isSecureRequest() && !App.DEBUG ) {`
- Impact: DEBUG flag can bypass security checks; dangerous in production

**Potential Security Edge Cases (Hordes):**
- Files: `Hordes/src/handler/GhostActions.hx` (lines 1267, 1395)
- Issue: Team member exclusion detection incomplete
- Code: `//TODO detect here an excluded team member and notify that to the user`
- Impact: Excluded players might bypass team restrictions

## Deprecated Code Still in Use

**SpriteLibBitmap Deprecated But Still Used:**
- Files: 
  - `Arkadeo/games/fafi360/src/Entity.hx`: imports `mt.deepnight.deprecated.SpriteLibBitmap`
  - `Arkadeo/games/fafi360/src/Game.hx`: same import
  - `libs-haxe3/mt/deepnight/deprecated/SpriteLibBitmap.hx`: the deprecated class itself
- Impact: Using deprecated code; may not receive updates; compatibility risk

**Deprecated Protocol Features (MonsterHotel):**
- Files: `MonsterHotel/common/com/Protocol.hx`
- Issue: `HFR_SendLove`, `HFR_ReturnLove`, `HFR_AskLove` marked as deprecated
- Impact: Old friend request types still handled; increases code complexity

## Test Coverage Gaps

**No Automated Tests Found:**
- Issue: No `.test.hx`, `.spec.hx`, `.test.mt` files found across entire codebase
- Files: All 4,720+ source files
- Risk: 
  - No regression detection for large refactors
  - Bugs in monolithic 8,000+ line classes go undetected
  - State machine changes untested (Hordes backend)
  - Game logic changes (ToolActions, CityActions) have no safety net

**Manual Testing Only:**
- Issue: Game logic relies entirely on manual QA
- Impact: High cost; inconsistent coverage; regressions slip through

## Scaling and Performance Concerns

**Unoptimized Database Queries (Hordes):**
- Files: `Hordes/src/db/User.hx`, `Hordes/src/db/Map.hx`
- Comments: 5+ "TODO à optimiser" markers on database operations
- Impact: Queries may not scale; performance degrades with user count

**Inefficient PathFinding Cache:**
- Files: `libs-haxe3/mt/deepnight/PathFinder.hx` (line 171)
- Issue: Memory-expensive cache disabled with TODO
- Code: `//cache[ getCacheID(fpt, path[j])] = sub.copy(); // TODO : trop coûteux en mémoire!`
- Impact: Pathfinding slower than possible; repeated calculations

**Linear Search for Destroyed Particles:**
- Files: `libs-haxe3/mt/deepnight/HParticle.hx` (line 112)
- Issue: No efficient tracking of destroyed particles
- Impact: O(n) cleanup; FPS drops with many particles

## Unclarity and Confusion Points

**Conflicting Merge Logic (Tool System):**
- Files: `Hordes/src/db/Tool.hx` (line 232)
- Comment: `// XXX vérifier s'il n'y a pas de conflits avec le isBroken en base...`
- Impact: Unclear if tool state is consistent; potential data corruption

**Duplicate State Variables:**
- Files: `Hordes/src/db/User.hx` (line 65)
- Issue: Comment indicates uncertainty about choice between SFlags and other implementations
- Code: `//TODO Utiliser un SFlags? plus léger, mais compliqué pour SQL CRON?`
- Impact: User state management unclear; potential inefficiency

**Map Generation Constants Hardcoded:**
- Files: `Hordes/src/MapGenerator.hx` (lines 91, 143, 192)
- Code: `var maxLevelForBuildingRNE = 10;//TODO mettre ds const.xml`
- Impact: Magic numbers; difficult to tune; should be in configuration

**Retro-Compatibility Debt:**
- Files: `Hordes/xml/fr/tools.xml` (line 75): `[TODO: retro-compatibilité]`
- Issue: Old data format support needed but not properly documented or tracked
- Impact: Unclear what backward compatibility must be maintained

## Dependency Risk

**Duplicate Implementation Overhead:**
- Both `libs-haxe2/` and `libs-haxe3/` contain nearly identical code
- Example: `mt/pix/Element.hx` exists in both with same bugs (matrix bug in both)
- Impact: Bug fixes must be applied twice; increases maintenance burden

**Macro-Heavy Codebase:**
- Signal system, Tween builder, and UI layout all use macros
- Files: `libs-haxe3/mt/signal/macros/SignalBuilder2.hx`, `libs-haxe3/mt/motion/macros/TweenBuilder.hx`
- Impact: Hard to understand at runtime; fragile to Haxe version changes; difficult to debug

## Missing Critical Safeguards

**No Input Validation Comments:**
- Files: Hordes backend action handlers lack clear validation docs
- Impact: Unclear what user inputs must be validated; potential injection bugs

**State Transition Gaps:**
- Files: `Hordes/src/handler/CityActions.hx` (multiple lines)
- Issue: State condition changes marked TODO; not all paths tested
- Examples:
  - Line 166: `//TODO ADD Notification` (user terrorized state)
  - Line 173: `//TODO ADD Notification` (user drunk state)
  - Line 180: `//TODO ADD Notification` (user drugged state)
  - Line 187: `//TODO ADD Notification` (user infected state)
- Impact: State changes may not notify properly; UI out of sync with server state

---

*Concerns audit: 2026-04-02*
