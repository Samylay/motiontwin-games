# Technology Stack

**Analysis Date:** 2026-04-02

## Languages

**Primary:**
- Haxe 2/3 - Client-side Flash/SWF games (primary language for game development)
- ActionScript 3 (AS3) - Legacy Flash development for some games (`*.as` files across projects)
- XML - Data configuration and game assets (goals, texts, levels)
- SQL - Database schema and data storage (MySQL format in `Pioupiouz/levels/levels.sql`)
- HTML/JavaScript - Web integration layer for Flash embedding

**Secondary:**
- CSS - Styling for web pages and design files
- Makefiles - Build automation

## Runtime

**Environment:**
- Flash Player - Primary runtime for compiled SWF files
- SWF (Shockwave Flash) - Binary format for compiled games
- Web Browser - Flash Player plugin host environment

**Package Manager:**
- Haxelib (Haxe library manager)
- Manual library inclusion via `-cp` (classpath) entries in `.hxml` files
- No package.json or npm configuration detected

## Frameworks

**Core:**
- Haxe - Compiled language targeting Flash/SWF (`*.hx` source files)
- Flash Standard Library - Built-in Flash APIs for graphics, sound, networking
- `format` library - Data format handling (referenced in 24+ `.hxml` files)

**Build/Compilation:**
- Haxe Compiler - Compiles `.hx` source code to `.swf` files
- Makefile - Build automation (e.g., `Alphabounce/client/Makefile`)
- `swfmake` - Post-compilation SWF assembly tool (56+ projects use this)
- `obfu9` - SWF obfuscation/optimization tool (observed in `Mush/clients/iso/iso.hxml`)

**Game Engines/Libraries:**
- Custom Motion Twin libraries located in `libs-haxe2/` and `libs-haxe3/`:
  - `bumdum` / `bumdum9` - Rendering and graphics engine
  - `DepthManager`, `Rand`, `OldRandom` - Utility libraries
  - Physics engine (`Phys.hx`)
  - Particle system (`Part.hx`)
  - Sprite management (`Sprite.hx`)

**Testing:**
- Not detected - Games built for direct Flash execution

## Key Dependencies

**Critical:**
- `haxe.Http` - HTTP client for server communication (API calls via XMLHttpRequest)
- `haxe.Unserializer` / `haxe.Serializer` - Binary serialization for network protocols
- `haxe.Timer` - Asynchronous timer and delay functions
- `flash.external.ExternalInterface` - JavaScript-Flash bridge communication (used in `Alphabounce/client/src/Api.hx`)
- `flash.SharedObject` - Local persistent storage (SWF local cache)
- `Xml` / `haxe.xml.Fast` - XML parsing for game data

**Graphics & Media:**
- `flash.display.*` - Display list and rendering
- `flash.media.Sound` - Audio playback
- Sound files embedded in SWF resources or external FLA (Flash authoring files)

**Infrastructure:**
- Custom `Protocol.hx` files - Game-specific communication protocols defined per project
- ODS (OpenDocument Spreadsheet) data builder - Macro-based data loading from spreadsheets
  - Located in `Mush/src/common/Protocol.hx` and similar project protocols
  - Uses pattern: `@:build(ods.Data.build("Data.ods", "roomType", "id"))`

## Configuration

**Environment:**
- Flash variables (flashVars) - Configuration passed from HTML to SWF (e.g., `lang=fr`)
- Compile-time conditionals using `-D` flags in `.hxml`:
  - `-D prod` - Production builds (enables optimizations, disables debug)
  - `-D swf-mark` - SWF version marking (90+ projects)
  - `-D editor` - Editor mode features
  - `-D data_lite` - Lightweight data mode
  - `-D iso` - Isometric rendering mode
  - `-D old_codec` - Legacy codec for backward compatibility
  - `-D spriteParticles` - Particle rendering mode
  - `-D mt_prot_encode` - Motion Twin protocol encoding

**Build:**
- `.hxml` files (Haxe build manifest) - Primary build configuration
  - Specifies source paths (`-cp`), output (`-swf`), main class (`-main`), libraries (`-lib`)
  - Example: `Alphabounce/client/client.hxml`, `Mush/clients/iso/iso.hxml`
- `prod.hxml` - Production build configuration (separate from debug builds)
- FLA files (Flash authoring) - Design and animation source
- `swfmake.xml` - SWF resource assembly configuration

**Server Communication:**
- Endpoint: `/play/intercom` - Standard API endpoint for all game clients
- Protocol: XML-wrapped serialized data over HTTP POST
- Fallback retry logic with 10 attempts and 60-second timeout

## Platform Requirements

**Development:**
- Haxe compiler (2.x or 3.x depending on project)
- Flash authoring tools (for FLA files with Adobe Flash Professional or equivalent)
- ODS spreadsheets for data definition
- Standard Unix tools (make, cp)

**Production:**
- Flash Player plugin (8-11 version range based on compilation targets):
  - SWF version 8 (77 projects) - Flash Player 8
  - SWF version 9 (7 projects) - Flash Player 9
  - SWF version 10 (17 projects) - Flash Player 10
  - SWF version 10.1 (observed in Mush) - Flash Player 10.1
  - SWF version 11 (10 projects) - Flash Player 11
- Modern web browser with Flash Player plugin installed
- MySQL database backend (evidenced by SQL schema files)

## Project Structure Overview

```
[game-name]/
├── client/          # Flash client source (Haxe + FLA)
├── www/             # Web server files (HTML, CSS, static assets)
├── web/             # Additional web resources
├── src/             # Shared source code (protocols, APIs)
├── data/            # Game data files (ODS spreadsheets, XML)
├── design/          # Design/artwork files (FLA, PSD, images)
├── fla/             # Flash project files
└── xml/             # XML configuration files
```

---

*Stack analysis: 2026-04-02*
