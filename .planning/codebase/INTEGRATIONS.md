# Integrations

## APIs & External Services

| Service | Purpose | Protocol | Location |
|---------|---------|----------|----------|
| Motion Twin Game Server | Core game backend | Custom binary/text protocol over HTTP | `/play/intercom` endpoint |
| Twinoid Platform | Cross-game identity, social features, goals | HTTP API | `twinoid.com` |

**Protocol encoding:** Custom client-server messages encoded between Flash client and server. Messages use structured format with command/response patterns.

## Data Storage

| Storage | Type | Usage |
|---------|------|-------|
| MySQL | Relational DB | Backend game state, user data, scores |
| SWF embedding | Binary | Assets (sprites, sounds, fonts) embedded in compiled SWF |
| SharedObject | Flash local storage | Client-side caching, preferences, save state |
| ODS spreadsheets | Game data source | Balance data, configuration (e.g. `LaBourinette/data/*.ods`) |

## Authentication & Identity

- **Custom session management** — Protocol-level encoding, not standard OAuth/JWT
- **Twinoid cross-game sync** — Shared identity layer across Motion Twin games (Hordes, Galaxy55, etc.)
- **flashVars** — Session tokens and config passed from HTML page into Flash at startup
- No third-party auth providers (Google, GitHub, etc.)

## Monitoring & Observability

- **trace()** — Primary debugging mechanism (Flash trace output)
- **Stack traces** — Haxe runtime error reporting
- No external monitoring services (no Sentry, Datadog, etc.)
- Conditional compilation (`#if debug`) for dev vs prod logging

## CI/CD & Deployment

- **Local build pipeline** — Make + Haxe compiler + `swfmake` + `obfu9` (obfuscation)
- **No CI server** — Manual local builds; no GitHub Actions, Jenkins, etc.
- **Deployment** — SWF files served as static assets from web server

## Environment Configuration

- **flashVars** — Runtime config injected from HTML (server URL, session data, feature flags)
- **Hardcoded endpoints** — Some server URLs embedded directly in source
- **Conditional compilation** — `#if` flags for platform/environment variants

## Webhooks & Callbacks

- **Client-server protocol messages** — Bidirectional command/response between Flash client and game server
- No third-party webhook integrations (Stripe, Twilio, etc.)

## Data Sharing Between Games

- **Twinoid** — Cross-game goal tracking, achievements, social graph shared across Motion Twin titles
- **Shared libraries** — Common Haxe code in `libs/` reused across multiple games (e.g. `mtt/`, `format/`)
- **ODS data files** — Spreadsheet-driven game balance shared across game variants

## External Resources & Assets

- **ODS spreadsheets** — Game data authored in LibreOffice/OpenOffice format, parsed at build time
- **SWF assets** — Flash asset libraries embedded or loaded at runtime
- **Custom format library** — `format/` lib for binary format parsing (SWF, ZIP, etc.)
