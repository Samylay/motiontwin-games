# Architecture

**Analysis Date:** 2026-04-02

## Pattern Overview

**Overall:** Multi-game archive with game-specific code organization

**Key Characteristics:**
- Each game is a self-contained project with independent source code
- Heavy use of Haxe language (with ActionScript fallback) for cross-platform compilation to Flash/JavaScript
- Data-driven design using XML configuration files for game content
- Clear separation between source code, data, and assets
- Modular architecture with distinct layers (database models, business logic, common utilities)

## Layers

**Database/Model Layer:**
- Purpose: Define persistent data structures and entity models for game state
- Location: `[game]/src/db/` (e.g., `Hordes/src/db/`, `Mush/src/db/`)
- Contains: Classes representing database entities (Building, User, Item, etc.)
- Depends on: Core types and data structures
- Used by: Handler/business logic layer

**Data/Domain Layer:**
- Purpose: Game-specific domain objects and enumerations
- Location: `[game]/src/data/` (e.g., `Hordes/src/data/`, `Mush/src/data/`)
- Contains: Game objects like Drop, Explo, Building, Tool, Objective
- Depends on: Type definitions and common utilities
- Used by: Business logic and handlers

**Business Logic/Handler Layer:**
- Purpose: Implement game mechanics, state transitions, and action processing
- Location: `[game]/src/handler/` (e.g., `Hordes/src/handler/`)
- Contains: Action handlers (CityActions, ExploActions, ToolActions, UserActions, etc.)
- Depends on: Database models, data objects, common utilities
- Used by: API/Protocol layer

**Common/Utilities Layer:**
- Purpose: Shared functionality, type definitions, cross-cutting utilities
- Location: `[game]/src/com/` (e.g., `Hordes/src/com/`) and `[game]/src/tools/`
- Contains: Common classes, protocol definitions, utilities
- Depends on: Core language features
- Used by: All layers

**Configuration/XML Data Layer:**
- Purpose: Store game content, balancing data, localization
- Location: `[game]/xml/[lang]/` (e.g., `Hordes/xml/en/buildings.xml`)
- Contains: Game configuration in XML format (buildings, items, upgrades, localized strings)
- Depends on: None (purely data)
- Used by: Data initialization and runtime systems

**Assets Layer:**
- Purpose: Graphics, sounds, and Flash resources
- Location: `[game]/fla/`, `[game]/assets/`, `[game]/gfx/`
- Contains: SWF files, PNG images, audio files
- Depends on: None (binary assets)
- Used by: Rendering/display system

## Data Flow

**Game Initialization:**

1. Entry point (Main.hx or equivalent) initializes core systems
2. XmlData/data initialization loads configuration from XML files
3. Database models are instantiated from loaded data
4. Handler layer is ready to process user actions
5. Rendering layer displays game state

**User Action Flow:**

1. Player input captured in client code
2. Action sent to handler (e.g., CityActions.doSomething())
3. Handler validates and applies business logic
4. Database/model state updated
5. Confirmation/response sent back to client
6. Rendering updates visual state

**State Management:**
- Centralized through XmlData static members (buildings, tools, jobs, etc.)
- Handler layer manages mutable state transitions
- Database models persist changes to underlying storage

## Key Abstractions

**XmlData:**
- Purpose: Central configuration and data loader for game content
- Examples: `Hordes/src/XmlData.hx`, `Mush/src/XmlData.hx`
- Pattern: Static class that loads, parses, and caches XML data on startup; provides getter methods for all game entities

**Handler Pattern:**
- Purpose: Encapsulate game action logic and state modifications
- Examples: `Hordes/src/handler/CityActions.hx`, `Hordes/src/handler/ExploActions.hx`
- Pattern: Static methods that receive action parameters, validate, apply effects, return results

**Domain Objects:**
- Purpose: Represent in-game entities with behavior
- Examples: `Hordes/src/Building.hx`, `Hordes/src/Horde.hx`, `Hordes/src/Job.hx`
- Pattern: Classes with properties and helper methods for game logic queries

**Type Definitions (Typedef):**
- Purpose: Lightweight data containers for configuration and messages
- Examples: `Common.hx` with Coordinates, ElectionDialog, HomeUpgrade typedefs
- Pattern: Haxe typedefs for structured data without class overhead

## Entry Points

**Main.hx / Game.hx:**
- Location: `[game]/src/Main.hx` (e.g., `Uppercup/src/Main.hx`) or variant Game.hx
- Triggers: Application startup
- Responsibilities: Initialize Flash stage, set up event listeners, start game loop, initialize core systems

**Api Class:**
- Location: `[game]/client/src/Api.hx` (browser-facing games)
- Triggers: Player interactions, server requests
- Responsibilities: Serialize actions to server, deserialize responses, manage client-side state

**XmlData.init():**
- Location: `[game]/src/XmlData.hx`
- Triggers: Early in application startup
- Responsibilities: Parse all XML configuration files, build in-memory data structures, validate configuration

**Handler Action Methods:**
- Location: `[game]/src/handler/[Domain]Actions.hx`
- Triggers: Server requests or client actions
- Responsibilities: Process specific game actions, update game state, validate rules

## Error Handling

**Strategy:** Try-catch with error logging to database

**Patterns:**
- Initialization code wrapped in try-catch (e.g., `XmlData.init()`)
- Errors logged to `db.Error` class for audit trail
- Stack traces captured and stored via `haxe.Stack.exceptionStack()`
- Debug output via `neko.Lib.print()` or equivalent

## Cross-Cutting Concerns

**Logging:** Error class (`db.Error`) stores exceptions and stack traces; console printing for debug

**Validation:** Handler layer validates action parameters before state modification

**Authentication:** Game-specific implementations; typically managed at HTTP request layer before reaching handlers

**Localization:** XML files per language directory (`xml/en/`, `xml/fr/`, etc.); content loaded dynamically based on locale

---

*Architecture analysis: 2026-04-02*
