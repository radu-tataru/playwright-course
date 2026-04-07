# Roadmap: Playwright Course for QA Engineers

**Milestone:** v1.0 — MVP Course (Sessions 0–6)
**Created:** 2026-04-07
**Phases:** 5

---

## Phases

- [ ] **Phase 1: Site Infrastructure** — Deploy GitHub Pages skeleton with full CSS stack, navigation, and interactive utilities
- [ ] **Phase 2: Exercise Infrastructure** — Codespaces-ready exercise repo with per-session starter/complete branches
- [x] **Phase 3: Foundation Content (Sessions 0–1)** — Environment setup and TypeScript primer for C# engineers
- [ ] **Phase 4: Core Test Content (Sessions 2–4)** — First test, locators, assertions — four flat-test sessions with quizzes and projects
- [ ] **Phase 5: Forms and POM Content (Sessions 5–6)** — Complete Swag Labs checkout flow and first Page Object Model

---

## Phase Overview

| # | Phase | Goal | Requirements | Success Criteria |
|---|-------|------|--------------|-----------------|
| 1 | Site Infrastructure | 2/3 | In Progress|  |
| 2 | Exercise Infrastructure | 1/2 | In Progress|  |
| 3 | Foundation Content (Sessions 0–1) | Learners can set up their environment and understand TypeScript's mental model before writing any Playwright code | CONT-01, CONT-02, LEARN-01, LEARN-03 | 4 criteria |
| 4 | Core Test Content (Sessions 2–4) | Learners can write, locate elements in, and assert on real Playwright tests — with quizzes and project assignments to verify understanding | CONT-03, CONT-04, CONT-05, QUIZ-01, QUIZ-02, QUIZ-03, QUIZ-04, QUIZ-05 | 5 criteria |
| 5 | Forms and POM Content (Sessions 5–6) | Learners can automate a complete form flow and refactor flat tests into a Page Object Model | CONT-06, CONT-07, LEARN-02, QUIZ-06 | 4 criteria |

---

## Phase Details

### Phase 1: Site Infrastructure
**Goal:** A GitHub Pages skeleton is live and all assets (CSS layers, Highlight.js, navigation JS) load correctly from the deployed subdirectory URL — proving the base path is correct before any session content is authored.
**Depends on:** Nothing (first phase)
**Requirements:** SITE-01, SITE-02, SITE-03, SITE-04, SITE-05, SITE-06, SITE-07
**Success Criteria:**
1. Visiting the GitHub Pages URL loads the index page with Pico CSS styling applied (no unstyled HTML flash, no 404 on CSS or JS assets)
2. A TypeScript code block on the template session page renders with syntax highlighting via Highlight.js
3. The session sidebar shows all session entries and the current page is visually highlighted as active
4. Prev/Next navigation links at the bottom of the template session page navigate to the correct adjacent pages
5. Clicking the copy-to-clipboard button on a code block copies its content to the clipboard
**Plans:** 2/3 plans executed

Plans:
- [x] 01-01-PLAN.md — CSS layer stack (tokens, layout, components, syntax) + GitHub Actions deploy workflow
- [x] 01-02-PLAN.md — HTML pages (index + template session) + JS modules (nav + utils)
- [x] 01-03-PLAN.md — Integration smoke tests + visual verification checkpoint

**UI hint**: yes
**Research flag**: standard
**Can run parallel with:** Phase 2

---

### Phase 2: Exercise Infrastructure
**Goal:** A public GitHub exercise repo exists that a learner can open in a Codespace and run `npx playwright test` successfully within five minutes, with ESLint catching missing-await errors from the first session.
**Depends on:** Nothing (parallel with Phase 1)
**Requirements:** EXER-01, EXER-02, EXER-03, EXER-04
**Success Criteria:**
1. Opening the exercise repo in a GitHub Codespace installs all dependencies automatically and the Playwright VS Code extension is active without any manual configuration steps
2. Running `npx playwright test` in the Session 0 starter branch executes without error (even with zero test files — Playwright exits cleanly)
3. Writing a Playwright call without `await` produces an ESLint error in the editor immediately, before any test is run
4. All `session-NN-starter` and `session-NN-complete` branches (Sessions 0–6) exist and each starter branch contains the pre-wired `package.json`, `playwright.config.ts`, and `/tests`, `/pages`, `/data` folder structure
**Plans:** 1/2 plans executed

Plans:
- [x] 02-01-PLAN.md — Core scaffold: package.json, playwright.config.ts, tsconfig.json, eslint.config.mjs, devcontainer.json, directory structure
- [x] 02-02-PLAN.md — Branch setup script (14 branches) + session-00-complete login test + human verification

**UI hint**: no
**Research flag**: standard
**Can run parallel with:** Phase 1

---

### Phase 3: Foundation Content (Sessions 0–1)
**Goal:** Learners can open their Codespace, verify Playwright runs, and understand how TypeScript's type system and async model work before writing a single Playwright call — including explicit C# mental model bridges.
**Depends on:** Phase 1 (site must be deployed), Phase 2 (exercise repo must exist)
**Requirements:** CONT-01, CONT-02, LEARN-01, LEARN-03
**Success Criteria:**
1. A learner following Session 0 can open the Codespace, fork the repo, and confirm `npx playwright test` exits with "0 passed" or "no tests found" — no environment failures
2. Session 1 shows the compiled JavaScript output of a typed TypeScript file, and a reader can identify at the end of the session that TypeScript types do not exist at runtime
3. Every session page in Sessions 0–1 opens with a "Why this matters" box that appears before any instructional content
4. Each session page in Sessions 0–1 contains at least one explicit C#+Reqnroll → Playwright concept bridge callout (e.g., Reqnroll step definitions ≈ Playwright test functions)
**Plans:** 3 plans

Plans:
- [x] 03-01-PLAN.md — Bridge callout CSS components (.bridge, .bridge-code) in components.css
- [x] 03-02-PLAN.md — Session 0: Environment Setup page (Codespace fork/open/verify walkthrough)
- [x] 03-03-PLAN.md — Session 1: TypeScript Primer page (types, interfaces, async/await, type erasure demo)

**UI hint**: yes
**Research flag**: standard
**Can run parallel with:** none

---

### Phase 4: Core Test Content (Sessions 2–4)
**Goal:** Learners can write a complete Playwright test from memory — choosing resilient locators, writing web-first assertions, understanding auto-waiting — and can demonstrate this through scenario-based quizzes and a project assignment.
**Depends on:** Phase 3
**Requirements:** CONT-03, CONT-04, CONT-05, QUIZ-01, QUIZ-02, QUIZ-03, QUIZ-04, QUIZ-05
**Success Criteria:**
1. A reader finishing Session 2 can identify every part of a `test()` block (test name, async function, `page.goto`, `expect`) and explain what each line does
2. Session 3 presents locator strategies in the explicit hierarchy (`getByRole`/`getByLabel` first, CSS selector second, XPath last resort), and the in-page quiz asks learners to choose the most resilient selector for a given scenario
3. Session 4 in-page quiz presents a flaky test and learners must identify whether the fix is an assertion type change, a locator change, or removal of a hardcoded wait — demonstrating understanding of Playwright's auto-waiting model
4. The Session 2 project assignment specifies exactly three Playwright tests to write against the Swag Labs login page, with a rubric listing acceptance criteria a reviewer can check
5. The Session 4 project assignment specifies tests for the product listing page including at least one assertion against dynamic content, with acceptance criteria
**Plans:** TBD
**UI hint**: yes
**Research flag**: standard
**Can run parallel with:** none

---

### Phase 5: Forms and POM Content (Sessions 5–6)
**Goal:** Learners can automate a complete multi-step form flow as flat tests and then refactor those same tests into a Page Object Model with at least two page classes — experiencing the "before" pain that POM solves before seeing the solution.
**Depends on:** Phase 4
**Requirements:** CONT-06, CONT-07, LEARN-02, QUIZ-06
**Success Criteria:**
1. Session 5 contains a complete, runnable Swag Labs checkout flow written as flat tests (no page objects), covering at minimum: login, add item to cart, proceed through checkout, verify order confirmation
2. Session 6 contains an annotated side-by-side or before/after example showing the same Swag Labs test written as a flat test (Session 5 style) and as a POM-refactored test — annotations call out each structural difference
3. A reader finishing Session 6 can identify `LoginPage` and `InventoryPage` as separate class files, and see how the test file uses them — without needing to read the implementation of the page classes
4. The Session 6 project assignment specifies refactoring the learner's previous tests into a POM with at least two page classes, with a rubric that can be evaluated by a human reviewer
**Plans:** TBD
**UI hint**: yes
**Research flag**: standard
**Can run parallel with:** none

---

## Progress

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 1. Site Infrastructure | 0/3 | Planning complete | — |
| 2. Exercise Infrastructure | 0/2 | Planning complete | — |
| 3. Foundation Content (Sessions 0–1) | 3/3 | Complete | 2026-04-07 |
| 4. Core Test Content (Sessions 2–4) | 0/? | Not started | — |
| 5. Forms and POM Content (Sessions 5–6) | 0/? | Not started | — |
