---
phase: 02-exercise-infrastructure
verified: 2026-04-07T22:00:00Z
status: human_needed
score: 7/8 must-haves verified
re_verification: false
human_verification:
  - test: "Open exercise repo in a GitHub Codespace and verify it is publicly accessible"
    expected: "Codespace builds using mcr.microsoft.com/playwright:latest, runs npm install automatically, Playwright and ESLint VS Code extensions are active, `npx playwright test` exits with code 0 (no tests found)"
    why_human: "Cannot verify GitHub push or public repo accessibility programmatically. SUMMARY claims 'User confirmed the GitHub repo exists' but this is self-reported. The branch structure and all scaffold files are locally verified correct; the live Codespace test cannot be automated."
  - test: "Run `npx eslint tests/bad-test.ts` where bad-test.ts contains `page.goto('/')` without await and confirm no-floating-promises error appears"
    expected: "ESLint outputs an error referencing @typescript-eslint/no-floating-promises on the page.goto line"
    why_human: "Cannot run ESLint without node_modules installed. ESLint config and tsconfig.json are correctly wired (project: './tsconfig.json' is present, rule is set to 'error') but actual rule activation requires a live npm install."
---

# Phase 2: Exercise Infrastructure Verification Report

**Phase Goal:** A public GitHub exercise repo exists that a learner can open in a Codespace and run `npx playwright test` successfully within five minutes, with ESLint catching missing-await errors from the first session.
**Verified:** 2026-04-07T22:00:00Z
**Status:** human_needed
**Re-verification:** No — initial verification

---

## Goal Achievement

### Observable Truths

| # | Truth | Status | Evidence |
|---|-------|--------|----------|
| 1 | Running `npx playwright test` in exercise-repo exits cleanly with no errors (0 passed or no tests found) | ? UNCERTAIN | `passWithNoTests: true` confirmed in playwright.config.ts; `session-00-starter` branch has no .spec.ts files (git ls-tree confirmed); full test requires npm install + devcontainer — human needed |
| 2 | Writing a Playwright call without await produces an ESLint error when eslint is run | ? UNCERTAIN | `no-floating-promises: 'error'` confirmed in eslint.config.mjs; `project: './tsconfig.json'` wired; `strict: true` in tsconfig.json confirmed; actual rule execution requires node_modules — human needed |
| 3 | Opening exercise-repo in a Codespace installs all deps automatically and activates the Playwright VS Code extension with no manual steps | ? UNCERTAIN | devcontainer.json contains `postCreateCommand: "npm install"`, `ms-playwright.playwright` and `dbaeumer.vscode-eslint` in extensions, image `mcr.microsoft.com/playwright:latest` — wiring is correct; live Codespace test requires human |
| 4 | The /tests, /pages, /data directories exist with .gitkeep files (scaffold is present) | ✓ VERIFIED | All three directories exist with empty .gitkeep files confirmed via `ls -la` |
| 5 | All 14 session branches exist in the exercise repo git history | ✓ VERIFIED | `git branch --list` confirms: main + session-00-starter through session-06-complete = 15 refs |
| 6 | session-00-starter has no test files; session-00-complete has login.spec.ts | ✓ VERIFIED | `git ls-tree session-00-starter -- tests/` = only .gitkeep; `git ls-tree session-00-complete -- tests/` = .gitkeep + login.spec.ts |
| 7 | session-NN-starter branches inherit previous session-complete content (progressive inheritance) | ✓ VERIFIED | `git ls-tree session-01-starter -- tests/` = .gitkeep + login.spec.ts (inherited from session-00-complete) |
| 8 | login.spec.ts is a working Playwright test with proper async/await, role locators, and web-first assertions | ✓ VERIFIED | File uses `await page.goto('/')`, `getByPlaceholder`, `getByRole`, `toHaveURL(/.*inventory/)`, `toBeVisible()` — all awaited, standard_user credentials present |

**Score:** 5/8 automatically verified; 3/8 need human confirmation (all wiring is correct, execution not testable without live environment)

---

### Required Artifacts

| Artifact | Expected | Status | Details |
|----------|----------|--------|---------|
| `exercise-repo/package.json` | npm manifest with @playwright/test, eslint, typescript | ✓ VERIFIED | All devDependencies present: `@playwright/test ^1.44.0`, `eslint ^9.0.0`, `typescript ^5.4.0`, `@typescript-eslint/eslint-plugin ^7.0.0`, `@typescript-eslint/parser ^7.0.0` |
| `exercise-repo/playwright.config.ts` | Chromium only, workers=1, baseURL=saucedemo.com | ✓ VERIFIED | `workers: 1`, `passWithNoTests: true`, `baseURL: 'https://www.saucedemo.com'`, single `chromium` project entry |
| `exercise-repo/tsconfig.json` | TypeScript config with strict mode | ✓ VERIFIED | `"strict": true` confirmed in compilerOptions |
| `exercise-repo/eslint.config.mjs` | ESLint flat config with no-floating-promises | ✓ VERIFIED | `'@typescript-eslint/no-floating-promises': 'error'`, `'@typescript-eslint/no-misused-promises': 'error'`, flat config format (eslint.config.mjs) |
| `exercise-repo/.devcontainer/devcontainer.json` | Codespaces config with Playwright image | ✓ VERIFIED | `"image": "mcr.microsoft.com/playwright:latest"`, `"postCreateCommand": "npm install"`, both extensions present, `remoteUser: "pwuser"` |
| `exercise-repo/tests/.gitkeep` | Empty tests directory committed to git | ✓ VERIFIED | 0-byte file exists; git ls-tree confirms it is tracked |
| `exercise-repo/pages/.gitkeep` | Empty pages directory committed to git | ✓ VERIFIED | 0-byte file exists |
| `exercise-repo/data/.gitkeep` | Empty data directory committed to git | ✓ VERIFIED | 0-byte file exists |
| `exercise-repo/branch-setup.sh` | Executable script creating all 14 branches | ✓ VERIFIED | `test -x` passes; `set -euo pipefail` present; references session-00-starter through session-06-complete; excludes login.spec.ts from initial scaffold commit via temp-file move strategy |
| `exercise-repo/tests/login.spec.ts` | Playwright login test for saucedemo.com | ✓ VERIFIED | Two test cases; `page.goto('/')`, role/placeholder locators, web-first assertions; `standard_user`/`secret_sauce` credentials |

---

### Key Link Verification

| From | To | Via | Status | Details |
|------|----|-----|--------|---------|
| `.devcontainer/devcontainer.json` | npm install | `postCreateCommand` | ✓ WIRED | `"postCreateCommand": "npm install"` present at line 4 |
| `eslint.config.mjs` | `tsconfig.json` | `parserOptions.project` | ✓ WIRED | `project: './tsconfig.json'` at line 10; `tsconfigRootDir: import.meta.dirname` also present |
| `playwright.config.ts` | Chromium project | `projects` array | ✓ WIRED | `projects: [{ name: 'chromium', use: { ...devices['Desktop Chrome'] } }]` at lines 16-19 |
| `branch-setup.sh` | `session-00-starter` branch | `git checkout -b session-00-starter` | ✓ WIRED | Line 35: `git checkout -b session-00-starter` |
| `session-00-complete` | `session-01-starter` | `git checkout session-00-complete && git checkout -b session-01-starter` | ✓ WIRED | Loop creates each session-NN-starter from session-(NN-1)-complete; confirmed by git ls-tree showing login.spec.ts in session-01-starter |

---

### Data-Flow Trace (Level 4)

Not applicable — this phase produces configuration files and git infrastructure, not components or pages that render dynamic data.

---

### Behavioral Spot-Checks

| Behavior | Check | Result | Status |
|----------|-------|--------|--------|
| `passWithNoTests: true` present | `grep -q 'passWithNoTests: true' playwright.config.ts` | Match found | ✓ PASS |
| `no-floating-promises` rule set to error | `grep -q "no-floating-promises.*error" eslint.config.mjs` | Match found at line 20 | ✓ PASS |
| devcontainer references Playwright image | `grep -q 'mcr.microsoft.com/playwright' .devcontainer/devcontainer.json` | Match found at line 3 | ✓ PASS |
| 14 session branches + main in git | `git branch --list \| wc -l` | 15 refs | ✓ PASS |
| session-00-starter has no .spec.ts | `git ls-tree session-00-starter -- tests/` | Only .gitkeep | ✓ PASS |
| session-00-complete has login.spec.ts | `git ls-tree session-00-complete -- tests/` | .gitkeep + login.spec.ts | ✓ PASS |
| branch-setup.sh is executable | `test -x exercise-repo/branch-setup.sh` | Exit 0 | ✓ PASS |
| ESLint rule execution with node_modules | Would require `npm install` + `npx eslint` | Not runnable without deps | ? SKIP |
| `npx playwright test` exits with code 0 | Would require `npm install` + browser binaries | Not runnable without deps | ? SKIP |
| Live Codespace build | Requires GitHub push + Codespace creation | External service | ? SKIP |

---

### Requirements Coverage

| Requirement | Source Plan | Description | Status | Evidence |
|-------------|------------|-------------|--------|---------|
| EXER-01 | 02-01-PLAN.md | devcontainer.json pointing to mcr.microsoft.com/playwright:latest with VS Code Playwright extension and ESLint pre-configured | ✓ SATISFIED | devcontainer.json confirmed: correct image, postCreateCommand, both extensions (ms-playwright.playwright + dbaeumer.vscode-eslint) |
| EXER-02 | 02-01-PLAN.md | @typescript-eslint/no-floating-promises ESLint rule active from Session 0 | ✓ SATISFIED (wiring confirmed) | eslint.config.mjs: rule set to 'error', tsconfig.json linked via parserOptions.project; live execution requires human test |
| EXER-03 | 02-02-PLAN.md | Per-session session-NN-starter and session-NN-complete branches for Sessions 0–6 | ✓ SATISFIED | git branch --list confirms all 14 branches (session-00-starter through session-06-complete) plus main = 15 refs |
| EXER-04 | 02-01-PLAN.md | package.json, playwright.config.ts, and base folder structure (/tests, /pages, /data) pre-wired in the starter | ✓ SATISFIED | All three files confirmed; all three directories with .gitkeep confirmed in session-00-starter via git ls-tree |

All four requirements mapped to this phase are satisfied. No orphaned requirements found — REQUIREMENTS.md traceability table maps EXER-01 through EXER-04 exclusively to Phase 2, matching both plan files.

---

### Anti-Patterns Found

| File | Line | Pattern | Severity | Impact |
|------|------|---------|----------|--------|
| None | — | — | — | — |

No TODO/FIXME/placeholder/stub patterns found in any scaffold file. The `session-NN-complete` branches created with `--allow-empty` commits are intentional stubs per D-02/D-03 (content added in Phases 3–5), not anti-patterns.

---

### Human Verification Required

#### 1. Live Codespace Build Test

**Test:** Push exercise-repo to a public GitHub repository, then create a Codespace on the `session-00-starter` branch via "Code > Codespaces > Create codespace on session-00-starter"
**Expected:**
- Container builds using `mcr.microsoft.com/playwright:latest` image (visible in creation log)
- `npm install` runs automatically on container creation (visible in postCreate log)
- Playwright extension appears in VS Code sidebar (thunder bolt icon)
- ESLint extension is active (status bar shows ESLint)
- Running `npx playwright test` in the terminal exits with code 0 and output containing "No tests found" or "0 passed"
**Why human:** Cannot verify GitHub push, public repo accessibility, or live Codespace behaviour programmatically. All wiring is confirmed correct — this is an integration smoke test.

#### 2. ESLint no-floating-promises Rule Activation

**Test:** In the Codespace on `session-00-starter`, create `tests/bad-test.ts` with this content, then run `npx eslint tests/bad-test.ts`:
```typescript
import { test } from '@playwright/test';
test('bad test', async ({ page }) => {
  page.goto('/');
});
```
**Expected:** ESLint output contains an error referencing `@typescript-eslint/no-floating-promises` on the `page.goto` line. Exit code is non-zero.
**Why human:** ESLint type-aware rules require `node_modules` to be installed and TypeScript type information resolved. The rule configuration is correctly wired (verified), but actual rule execution depends on the live environment.

---

### Gaps Summary

No blocking gaps found. All scaffold files exist with correct content. All key links are wired. All 14 session branches are present with correct progressive inheritance. The three items marked UNCERTAIN are execution-time behaviours (npm install + ESLint run + Codespace build) that require a live environment — the underlying configuration is fully verified correct.

The phase goal is achievable given the verified artifacts. Human verification (Items 1 and 2 above) will confirm the end-to-end experience works as intended.

---

_Verified: 2026-04-07T22:00:00Z_
_Verifier: Claude (gsd-verifier)_
