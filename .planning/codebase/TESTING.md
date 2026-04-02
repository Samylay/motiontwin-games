# Testing

## Overview

No formal automated test framework in use. Testing is ad-hoc and manual, relying on dedicated test classes and visual/interactive verification in Flash Player.

## Test Framework

| Aspect | Status |
|--------|--------|
| Unit test framework | None (no Jest, Vitest, HaxeUnit, or equivalent) |
| Integration tests | None |
| CI test runner | None |
| Test coverage tracking | None |

## Test Files & Locations

Ad-hoc test classes found in the codebase:

- `Galaxy55/fla/client/src/gen/Test.hx` — Galaxy55 test harness
- `LaBourinette/src/game/viewer/Tester.hx` — LaBourinette visual tester

These are standalone Haxe classes that exercise game logic manually.

## Testing Patterns

**Conditional compilation for dev/test:**
```haxe
#if debug
  trace("Debug info: " + value);
  // dev-only test paths
#end
```

**Ad-hoc test classes:**
- Dedicated `Test.hx` / `Tester.hx` files instantiated manually during development
- Test logic runs inside Flash Player, verified visually or via trace output

**trace() debugging:**
- Primary mechanism for inspecting state during development
- Flash trace output visible in browser debug console or standalone player

## Test Execution

- **No automated runner** — Tests run by launching the SWF in Flash Player/browser
- **Manual verification** — Developer observes visual output and trace logs
- **Build-time checks** — Haxe compiler type checking acts as a lightweight correctness gate

## Coverage

- **No coverage metrics** — No tooling to measure what is tested
- **Compiler as safety net** — Haxe's strong static typing catches many errors at compile time
- **Visual regression** — Game appearance verified manually

## Recommendations for Future Testing

- Consider HaxeUnit or utest for unit-level Haxe testing
- CI could run `haxe build.hxml` as a compile-check gate
- ODS data parsing logic is a good candidate for isolated unit tests
