---
phase: 02-exercise-infrastructure
plan: 01
subsystem: infra
tags: [playwright, typescript, eslint, devcontainer, codespaces, github-pages]

# Dependency graph
requires: []
provides:
  - exercise-repo/ directory with complete session-00-starter scaffold (9 files)
  - playwright.config.ts targeting Chromium only, workers=1, baseURL=saucedemo.com
  - ESLint flat config enforcing no-floating-promises as error from Session 0
  - devcontainer.json for one-click Codespaces setup with Playwright Docker image
  - tests/, pages/, data/ directories scaffolded with .gitkeep for git tracking
affects:
  - 02-02 (session branching builds on this scaffold)
  - 03-foundation-content (Session 0 HTML links to this exercise repo)

# Tech tracking
tech-stack:
  added:
    - "@playwright/test ^1.44.0"
    - "@typescript-eslint/eslint-plugin ^7.0.0"
    - "@typescript-eslint/parser ^7.0.0"
    - "eslint ^9.0.0"
    - "typescript ^5.4.0"
    - "mcr.microsoft.com/playwright:latest (Docker image for Codespaces)"
  patterns:
    - "ESLint v9 flat config format (eslint.config.mjs, not .eslintrc)"
    - "passWithNoTests: true allows clean exit before any test files exist"
    - "remoteUser: pwuser matches non-root user in Playwright Docker image"
    - "parserOptions.project links ESLint to tsconfig.json for type-aware rules"

key-files:
  created:
    - exercise-repo/package.json
    - exercise-repo/playwright.config.ts
    - exercise-repo/tsconfig.json
    - exercise-repo/.gitignore
    - exercise-repo/eslint.config.mjs
    - exercise-repo/.devcontainer/devcontainer.json
    - exercise-repo/tests/.gitkeep
    - exercise-repo/pages/.gitkeep
    - exercise-repo/data/.gitkeep
  modified: []

key-decisions:
  - "Chromium only with workers=1 for predictable beginner output (D-05)"
  - "baseURL=saucedemo.com as single practice app for all sessions (D-06)"
  - "ESLint flat config (eslint.config.mjs) for ESLint v9 compatibility (D-07)"
  - "no-floating-promises active from Session 0 — catches silent bugs in editor before tests run (D-08)"
  - "remoteUser=pwuser matches non-root user in mcr.microsoft.com/playwright image"
  - "tsconfig.json strict mode required for no-floating-promises to resolve Promise types"

patterns-established:
  - "Exercise repo is separate from course site repo — keeps Codespace workspace clean"
  - "Bare scaffold (no example test) so learners write their first test from scratch in Session 0"
  - "All session branches inherit this scaffold via progressive branching (D-02)"

requirements-completed: [EXER-01, EXER-02, EXER-04]

# Metrics
duration: 8min
completed: 2026-04-07
---

# Phase 02 Plan 01: Exercise Infrastructure Scaffold Summary

**Codespaces-ready exercise repo scaffold with Playwright+TypeScript+ESLint wiring, enforcing no-floating-promises from day one, targeting saucedemo.com with Chromium-only config**

## Performance

- **Duration:** 8 min
- **Started:** 2026-04-07T18:45:33Z
- **Completed:** 2026-04-07T18:53:00Z
- **Tasks:** 2
- **Files modified:** 9

## Accomplishments

- Created complete session-00-starter scaffold with all 9 files needed to open the repo in Codespaces and run `npx playwright test` cleanly
- Configured ESLint v9 flat config with `@typescript-eslint/no-floating-promises` as an error, linked to tsconfig.json for type-aware linting
- Set up devcontainer.json with mcr.microsoft.com/playwright:latest, auto-installing deps via postCreateCommand and activating Playwright + ESLint VS Code extensions

## Task Commits

Each task was committed atomically:

1. **Task 1: Create package.json, playwright.config.ts, tsconfig.json, and .gitignore** - `d20b46c` (feat)
2. **Task 2: Create eslint.config.mjs, devcontainer.json, and directory scaffolding** - `1aa00e8` (feat)

**Plan metadata:** (docs commit — see below)

## Files Created/Modified

- `exercise-repo/package.json` - npm manifest with @playwright/test, eslint, typescript devDependencies
- `exercise-repo/playwright.config.ts` - Playwright config: Chromium only, workers=1, baseURL=saucedemo.com, passWithNoTests=true
- `exercise-repo/tsconfig.json` - TypeScript config with strict mode enabled (required for ESLint type-aware rules)
- `exercise-repo/.gitignore` - Excludes node_modules, dist, test-results, playwright-report
- `exercise-repo/eslint.config.mjs` - ESLint v9 flat config: no-floating-promises and no-misused-promises as errors
- `exercise-repo/.devcontainer/devcontainer.json` - Codespaces config: playwright:latest image, npm install on create, Playwright+ESLint extensions
- `exercise-repo/tests/.gitkeep` - Empty placeholder to commit tests/ directory
- `exercise-repo/pages/.gitkeep` - Empty placeholder to commit pages/ directory
- `exercise-repo/data/.gitkeep` - Empty placeholder to commit data/ directory

## Decisions Made

- Used `remoteUser: "pwuser"` in devcontainer.json — the Playwright Docker image creates this non-root user; VS Code must run as this user, not root
- Added `@typescript-eslint/no-misused-promises` alongside `no-floating-promises` — companion rule preventing unhandled promise rejections, minimal noise addition
- Kept tsconfig.json in `strict: true` mode (discretion per D-context) — necessary for the ESLint rule to resolve Promise types correctly

## Deviations from Plan

None — plan executed exactly as written.

## Issues Encountered

None.

## User Setup Required

None — no external service configuration required.

## Next Phase Readiness

- Complete session-00-starter scaffold ready for Phase 02 Plan 02 (session branching)
- All 9 scaffold files verified present with correct content
- The exercise repo directory lives at `exercise-repo/` in the project root — user will push this to a new GitHub repo when ready
- Session 0 HTML (Phase 3) can embed the Codespaces link once the exercise repo is pushed to GitHub

## Self-Check: PASSED

All 9 scaffold files confirmed present. Both task commits (d20b46c, 1aa00e8) confirmed in git log.

---
*Phase: 02-exercise-infrastructure*
*Completed: 2026-04-07*
