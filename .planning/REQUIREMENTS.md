# Requirements: Playwright Course for QA Engineers

**Defined:** 2026-04-07
**Core Value:** Engineers leave each session able to write and run real tests — not just read documentation and wait until the end.

## v1 Requirements

### Site Infrastructure

- [x] **SITE-01**: Course site is a flat HTML5/CSS3 multi-page static site deployable to GitHub Pages with no build step
- [x] **SITE-02**: GitHub Pages skeleton deployed with `<base>` tag fix before any content is authored (prevents base URL 404s)
- [x] **SITE-03**: Pico CSS v2.1.1 (classless CDN) applied site-wide for consistent visual style with zero class markup
- [x] **SITE-04**: Highlight.js 11.11.1 (CDN) renders syntax-highlighted TypeScript/JavaScript on all code blocks
- [x] **SITE-05**: Session navigation sidebar shows all sessions with active-state highlighting current page
- [x] **SITE-06**: Prev/Next navigation links appear at bottom of each session page
- [x] **SITE-07**: Copy-to-clipboard button on all `<pre>` code blocks

### Exercise Infrastructure

- [x] **EXER-01**: Exercise repo includes `devcontainer.json` pointing to `mcr.microsoft.com/playwright:latest` with VS Code Playwright extension and ESLint pre-configured
- [x] **EXER-02**: `@typescript-eslint/no-floating-promises` ESLint rule is active in the starter repo from Session 0
- [x] **EXER-03**: Per-session `session-NN-starter` and `session-NN-complete` branches exist for Sessions 0–6
- [x] **EXER-04**: `package.json`, `playwright.config.ts`, and base folder structure (`/tests`, `/pages`, `/data`) are pre-wired in the starter

### Course Content — Sessions 0–6

- [ ] **CONT-01**: Session 0 — Environment setup: Codespaces link, fork instructions, verify Playwright runs (`npx playwright test`)
- [ ] **CONT-02**: Session 1 — TypeScript for C# developers: types, interfaces, classes, modules, async/await mental model, type erasure demo (compiled JS output shown)
- [ ] **CONT-03**: Session 2 — First Playwright test: test anatomy (`test()`, `expect()`, `page.goto()`), `playwright.config.ts` basics, running tests in headed mode
- [ ] **CONT-04**: Session 3 — Locators: `getByRole`/`getByLabel` first, CSS selector fallback, XPath last resort; Playwright Inspector demo
- [ ] **CONT-05**: Session 4 — Assertions and auto-waiting: web-first assertions, retry model, `waitForTimeout` as anti-pattern, `waitForLoadState`
- [ ] **CONT-06**: Session 5 — Form interactions: filling inputs, selecting dropdowns, handling checkboxes; complete Swag Labs checkout flow as flat tests
- [ ] **CONT-07**: Session 6 — First POM: extract `LoginPage` and `InventoryPage` classes; refactor Session 5 tests to use them; `before/after` annotated example

### Learning Aids

- [ ] **LEARN-01**: Each session page opens with a "Why this matters" box explaining relevance before diving into content
- [ ] **LEARN-02**: Session 6 includes an annotated before/after example showing the same Swag Labs test flat vs. refactored to POM
- [ ] **LEARN-03**: Each session page includes explicit C#+Reqnroll → Playwright concept bridge callout where applicable

### Quizzes & Assessment

- [ ] **QUIZ-01**: Session 2 in-page quiz (scenario-based): async/await mental model, missing-await failure identification
- [ ] **QUIZ-02**: Session 3 in-page quiz (scenario-based): locator choice — which selector is most resilient and why
- [ ] **QUIZ-03**: Session 4 in-page quiz (scenario-based): assertion selection, flaky test diagnosis
- [ ] **QUIZ-04**: Session 2 project spec: write 3 Playwright tests against Swag Labs login page (acceptance criteria rubric provided)
- [ ] **QUIZ-05**: Session 4 project spec: write tests for product listing page including assertions against dynamic content
- [ ] **QUIZ-06**: Session 6 project spec: refactor previous tests into a POM with at least two page classes

---

## v2 Requirements

### Extended Course Content (Sessions 7–12)

- **CONT-08**: Session 7 — Multi-page POM + test data separation (`/pages`, `/tests`, `/data` folder structure)
- **CONT-09**: Session 8 — Fixtures: typed fixtures extending `test`, fixtures as DI/IoC analogy from C#, replaces `beforeEach` boilerplate
- **CONT-10**: Session 9 — `playwright.config.ts` in depth: environments, multiple projects, HTML reporter
- **CONT-11**: Session 10 — API testing: `request` fixture, RESTful Booker app, hybrid API setup + UI assertion tests
- **CONT-12**: Session 11 — Anti-flakiness audit: diagnose a provided flaky test suite, test isolation, retry logic
- **CONT-13**: Session 12 — Capstone framework review, next-steps overview, brief CI/CD mention (view-only)

### Extended Assessment

- **QUIZ-07**: Quizzes for Sessions 7–12
- **QUIZ-08**: Session project specs for Sessions 8, 10, 12

### Reference Pages

- **REF-01**: C# to TypeScript cheat sheet reference page (types, async, classes, modules mapped)
- **REF-02**: Reqnroll to Playwright concept map reference page

### Polish

- **SITE-08**: Fully responsive layout for mobile (readable on phone)
- **SITE-09**: Full `syntax.css` final pass with github-dark theme

---

## Out of Scope

| Feature | Reason |
|---------|--------|
| Backend / server-side | Static-only mandate; GitHub Pages has no server runtime |
| User authentication / accounts | No backend; no grading system |
| Automated grading | Manual rubric review only; no server to evaluate submissions |
| BDD/Gherkin exercises | Teach native `test()` style; avoid false C# comfort; briefly acknowledge Cucumber integration exists |
| XPath-first locator teaching | Playwright recommends role/label selectors; teaching XPath-first causes rework |
| Parallel execution in early sessions | Confusing failures before learners understand test isolation; teach `--workers 1` first |
| JavaScript-only exercises | TypeScript throughout for C# audience consistency |
| CI/CD pipeline configuration | Advanced topic deferred beyond course scope |
| Video supplements | Static written content ages better; out of scope for static site |
| Coverage of Jest/Vitest | Stay within `@playwright/test` to avoid tool confusion |

---

## Traceability

| Requirement | Phase | Status |
|-------------|-------|--------|
| SITE-01 | Phase 1 | Complete |
| SITE-02 | Phase 1 | Complete |
| SITE-03 | Phase 1 | Complete |
| SITE-04 | Phase 1 | Complete |
| SITE-05 | Phase 1 | Complete |
| SITE-06 | Phase 1 | Complete |
| SITE-07 | Phase 1 | Complete |
| EXER-01 | Phase 2 | Complete |
| EXER-02 | Phase 2 | Complete |
| EXER-03 | Phase 2 | Complete |
| EXER-04 | Phase 2 | Complete |
| CONT-01 | Phase 3 | Pending |
| CONT-02 | Phase 3 | Pending |
| CONT-03 | Phase 4 | Pending |
| CONT-04 | Phase 4 | Pending |
| CONT-05 | Phase 4 | Pending |
| CONT-06 | Phase 5 | Pending |
| CONT-07 | Phase 5 | Pending |
| LEARN-01 | Phase 3 | Pending |
| LEARN-02 | Phase 5 | Pending |
| LEARN-03 | Phase 3 | Pending |
| QUIZ-01 | Phase 4 | Pending |
| QUIZ-02 | Phase 4 | Pending |
| QUIZ-03 | Phase 4 | Pending |
| QUIZ-04 | Phase 4 | Pending |
| QUIZ-05 | Phase 4 | Pending |
| QUIZ-06 | Phase 5 | Pending |

**Coverage:**
- v1 requirements: 27 total
- Mapped to phases: 27
- Unmapped: 0 ✓

---
*Requirements defined: 2026-04-07*
*Last updated: 2026-04-07 after roadmap creation*
