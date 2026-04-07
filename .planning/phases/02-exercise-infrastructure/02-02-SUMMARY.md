---
phase: 02-exercise-infrastructure
plan: "02"
subsystem: infra
tags: [playwright, git, bash, typescript, saucedemo]

# Dependency graph
requires:
  - phase: 02-exercise-infrastructure plan 01
    provides: exercise-repo scaffold with package.json, playwright.config.ts, devcontainer, ESLint, and directory structure

provides:
  - branch-setup.sh — executable shell script that git-inits the exercise-repo and creates all 14 session branches (session-00-starter through session-06-complete)
  - tests/login.spec.ts — the session-00-complete Playwright test against Swag Labs using role/placeholder locators and web-first assertions
  - Complete 14-branch git structure with progressive inheritance strategy (session-NN-starter inherits session-(NN-1)-complete)

affects:
  - 03-foundation-content
  - 04-core-test-content
  - 05-forms-pom-content
  - all session HTML pages that link to branch-specific Codespace URLs

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Progressive branch inheritance: each session-NN-starter is branched from session-(NN-1)-complete"
    - "session-NN-complete stubs: empty commits — content added in later phases (3/4/5)"
    - "session-00-starter: bare scaffold with NO test files so learners write their first test from scratch"
    - "Shell script with set -euo pipefail for fail-loud git operations"

key-files:
  created:
    - exercise-repo/branch-setup.sh
    - exercise-repo/tests/login.spec.ts
  modified: []

key-decisions:
  - "branch-setup.sh excludes login.spec.ts from the main/session-00-starter commit — bare scaffold has no test files; test added only when creating session-00-complete"
  - "Branch naming uses master→main rename (git init defaults to master on some systems — script always renames to main before branching)"
  - "session-01-complete through session-06-complete are empty stubs; content scaffolded in Phases 3–5"

patterns-established:
  - "Exercise repo branch convention: session-NN-starter / session-NN-complete for sessions 00–06 (14 branches + main = 15 refs)"
  - "Login test pattern: role/placeholder locators + web-first assertions (toHaveURL, toBeVisible) — establishes style for all subsequent session tests"

requirements-completed:
  - EXER-03

# Metrics
duration: ~20min
completed: "2026-04-07"
---

# Phase 02 Plan 02: Exercise Repo Branch Structure Summary

**14-branch git structure for the Playwright exercise repo created via branch-setup.sh, with progressive session inheritance and session-00-complete login test against Swag Labs**

## Performance

- **Duration:** ~20 min
- **Started:** 2026-04-07 (continuation of phase 02 after 02-01)
- **Completed:** 2026-04-07
- **Tasks:** 2 (Task 1 automated, Task 2 human-verify)
- **Files modified:** 2

## Accomplishments

- `branch-setup.sh` creates all 14 session branches with correct progressive inheritance (session-00-starter through session-06-complete) in a single run
- `tests/login.spec.ts` provides the session-00-complete reference test: two scenarios covering valid login (inventory page navigation) and invalid login (error message visibility)
- User confirmed the GitHub repo exists and the branch structure is in place (Task 2 human verification passed)

## Task Commits

1. **Task 1: Create tests/login.spec.ts and branch-setup.sh** - `82fc89d` (feat)
2. **Fix: exclude login.spec.ts from main commit, rename master→main** - `f605844` (fix — Rule 1 auto-fix applied post-task-1)

**Plan metadata:** (created in this session)

## Files Created/Modified

- `exercise-repo/branch-setup.sh` — Executable shell script: git-init, commits scaffold to main, creates 14 session branches with progressive inheritance, prints next-steps for GitHub push
- `exercise-repo/tests/login.spec.ts` — Two-test Playwright suite for Swag Labs login: valid credentials → inventory URL assertion; invalid credentials → error data-testid assertion

## Decisions Made

- `branch-setup.sh` must explicitly exclude `tests/login.spec.ts` from `git add .` in the initial main commit — the file physically exists in `exercise-repo/` at script-run time, so a naive `git add .` would include it. Fixed with targeted `git add` of only scaffold files.
- `git init` defaults to `master` on some systems — script always renames the initial branch to `main` using `git branch -m main` before creating session branches.
- session-01-complete through session-06-complete are committed as empty stubs using `--allow-empty`; Phase 3/4/5 will populate them with per-session exercise solutions.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] branch-setup.sh included login.spec.ts in initial main commit**
- **Found during:** Post-task-1 review
- **Issue:** The script used `git add .` to commit the scaffold, which would also commit `tests/login.spec.ts` to the main branch and session-00-starter — violating D-04 (session-00-starter must have NO test files)
- **Fix:** Rewrote the initial commit section to add scaffold files explicitly (package.json, playwright.config.ts, tsconfig.json, eslint.config.mjs, .devcontainer/, tests/.gitkeep, pages/.gitkeep, data/.gitkeep, .gitignore) and exclude login.spec.ts; also added `git branch -m main` to normalize the default branch name
- **Files modified:** exercise-repo/branch-setup.sh
- **Verification:** Script logic reviewed — session-00-starter branch receives only scaffold files; login.spec.ts added only at session-00-complete creation
- **Committed in:** f605844 (fix(02-02))

---

**Total deviations:** 1 auto-fixed (Rule 1 — bug)
**Impact on plan:** Fix was essential for correctness. Without it, session-00-starter would contain the login test, breaking the "learners write their first test from scratch" experience.

## Issues Encountered

- `git init` uses `master` as default branch name on some Linux systems — branch-setup.sh was updated to always rename to `main` before creating session branches, ensuring compatibility regardless of git config.

## User Setup Required

After this plan, the user must run the branch-setup.sh and push to GitHub:

```bash
cd exercise-repo
chmod +x branch-setup.sh
./branch-setup.sh
git remote add origin https://github.com/YOUR_USERNAME/playwright-course-exercises.git
git push --all
```

User confirmed the GitHub repo exists and the branch structure is in place.

## Next Phase Readiness

- EXER-03 satisfied: branch-setup.sh creates all 14 session branches
- EXER-04 satisfied via inheritance: all starter branches contain the full scaffold from session-00-starter
- Exercise repo is ready for Phase 3 (Foundation Content) to reference branch-specific Codespace URLs
- session-00-complete login test establishes the locator and assertion style for all future session tests
- No blockers for Phase 3 content authoring

---
*Phase: 02-exercise-infrastructure*
*Completed: 2026-04-07*
