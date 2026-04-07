# Project Research Summary

**Project:** Playwright TypeScript Course for QA Engineers
**Domain:** Static online training course — Playwright + TypeScript for C#+Reqnroll engineers
**Researched:** 2026-04-07
**Confidence:** HIGH

## Executive Summary

This is a static HTML5/CSS3 course website hosted on GitHub Pages, teaching Playwright with TypeScript to manual QA engineers who have a C#+Reqnroll background. The right approach is to keep the site genuinely zero-build — Pico CSS v2.1.1 (classless, CDN), Highlight.js 11.11.1 (CDN), and ~60 lines of vanilla JS handle all presentation and interactivity needs. Exercise delivery via GitHub Codespaces with the official `mcr.microsoft.com/playwright` Docker image eliminates the single largest course-killer: environment setup failures on corporate Windows machines. These are not tentative options; every alternative (Jekyll, Bootstrap, Tailwind, StackBlitz, local-only setup guides) either violates the no-build constraint or introduces well-documented failure modes for this audience.

The recommended curriculum is 12 sessions with a strict pedagogical gate: Sessions 0–5 build raw Playwright fluency (TypeScript basics, first test, locators, assertions, form interactions) before any POM abstraction is introduced. Sessions 6–8 introduce POM incrementally. Sessions 9–12 cover configuration, API testing, anti-flakiness, and capstone review. The entire course is threaded through a single public practice app (Swag Labs / saucedemo.com), so learners extend one test suite rather than starting fresh each session — this "incremental project thread" is the strongest differentiator against existing Playwright courses.

The three risks worth calling out: (1) teaching POM before learners can write a flat test from memory — this destroys confidence and the course must guard against it architecturally by placing POM no earlier than Session 6; (2) treating `await` as boilerplate rather than teaching the async mental model — include `@typescript-eslint/no-floating-promises` in the starter repo from Session 1 and demonstrate a missing-await failure live; (3) GitHub Pages base URL 404s — deploy the skeleton site to GitHub Pages before authoring any content, because root-relative paths silently break on project-page subdirectory deployments.

---

## Key Findings

### Recommended Stack

The no-build constraint is the central design driver. Every tool chosen must work via CDN or be native to the browser. Pico CSS v2.1.1 in classless mode provides a full baseline (dark mode, responsive typography, styled `<details>`, `<code>`, `<pre>`) with one CDN `<link>` and zero class attributes in HTML. Highlight.js 11.11.1 handles TypeScript/JavaScript syntax highlighting with a single `hljs.highlightAll()` call and includes TypeScript detection in the default bundle — Prism.js v1 is maintenance-only and Shiki is build-time only. The quiz layer is custom vanilla JS (~60 lines) using `localStorage` for session-level persistence; QuizLib.js was last updated in 2017 and is abandoned. System fonts eliminate Google Fonts CDN (GDPR, corporate proxy blocking). GitHub Codespaces with `mcr.microsoft.com/playwright:latest` is the exercise delivery mechanism; local setup guides predictably fail for a subset of Windows corporate users.

**Core technologies:**
- **Plain HTML5 + CSS3**: Site structure — mandated by PROJECT.md; zero maintenance surface
- **Pico CSS v2.1.1 (classless, CDN)**: Base styling — semantic HTML only, built-in dark mode, no build step
- **CSS Custom Properties (native)**: Theming — brand colors, code accent, dark mode overrides
- **Highlight.js 11.11.1 (CDN)**: Syntax highlighting — single call, TypeScript included, auto-detects
- **Vanilla JS ES2020 (no framework)**: Quiz engine, nav state — total control, no third-party staleness risk
- **localStorage (browser native)**: Session-level quiz progress — zero backend, no GDPR scope
- **GitHub Pages**: Hosting — zero config, free, serves raw HTML from repo root
- **GitHub Codespaces + `mcr.microsoft.com/playwright`**: Exercise delivery — eliminates Node/browser setup failures; 60 free hours/month per student is sufficient for 10–12 sessions
- **`.devcontainer/devcontainer.json`**: Pre-configures VS Code, Playwright extension, ESLint, browsers for students

### Expected Features

**Must have (table stakes) — learners expect these; absence signals an unprofessional product:**
- Clear session-by-session syllabus visible upfront
- Working, syntax-highlighted code samples on every concept page
- Runnable starter kit: GitHub repo with `package.json`, `playwright.config.ts`, folder structure pre-wired
- Environment setup guide (Session 0) — must succeed before Session 1 or the course stalls
- In-page knowledge-check quizzes (scenario-based, not rote recall)
- Session project assignments with "done when..." acceptance criteria
- C#+Reqnroll to Playwright mental model bridge callouts throughout
- Dedicated TypeScript primer for C# developers (async/await, type erasure, modules)
- Session prev/next navigation
- Copy-to-clipboard on code blocks
- Mobile-readable layout (readable on phone, not a full mobile-first redesign)

**Should have (differentiators) — present in strong courses, absent in mediocre ones:**
- Incremental project thread: same Swag Labs test suite extended across Sessions 2–8 — single biggest differentiator
- C# to TypeScript cheat sheet: one bookmarkable reference page mapping types, constructs, async patterns
- Reqnroll concepts to Playwright concepts mapping (testing philosophy, not just syntax)
- "Why this matters" framing per session — adult learners need relevance before engagement
- Deliberate anti-flakiness instruction: locator hygiene, auto-wait model, `waitForTimeout` as anti-pattern
- Locator strategy hierarchy taught explicitly: `getByRole`/`getByLabel` first, CSS second, XPath last resort
- Fixtures taught as the C# DI/IoC analogy after learners have experienced the `beforeEach` pain it solves
- Per-session "what you'll have at the end" box — combats "did I learn anything today?" feeling
- Annotated before/after POM refactoring examples
- Public exercise repo with per-session `session-N-complete` branches for learners who fall behind

**Defer (v2+):**
- Sessions 7–12 content (validate Sessions 1–6 before building the back half)
- Full HTML reporter walkthrough (needs real framework output)
- API testing session (requires separate mental model shift — validate POM first)
- Mobile-responsive polish pass
- Video supplements
- Advanced features (mobile emulation, visual regression, tracing) — brief mention only in capstone

**Explicit anti-features (do not build):**
- BDD/Gherkin exercises — teach native `test()` style; briefly acknowledge Cucumber integration exists
- Automated grading — use acceptance criteria rubrics instead
- User accounts or backend of any kind
- Coverage of Jest/Vitest — stay in `@playwright/test`
- XPath-first locator teaching — causes rework when proper locators are introduced later
- Parallel test execution configuration in early sessions — teach `--workers 1` first

### Architecture Approach

The site is a flat-file multi-page static architecture: one HTML file per session, shared CSS in layered files (`reset.css` to `tokens.css` to `layout.css` to `components.css` to `syntax.css`), and three scoped JS modules (`quiz.js`, `nav.js`, `utils.js`). Quiz questions live in per-session JSON files (`data/quiz/NN-quiz.json`) fetched at page load, separating content from the quiz engine and enabling non-developer question edits. Navigation active-state is entirely in `nav.js` (reads `window.location.pathname`); the sidebar HTML is copy-pasted across session files — acceptable at 12 sessions, refactor to a web component only if count grows beyond 12. All exercise starter files live in `exercises/session-NN/` subdirectories of one repo; students fork once. The `<base href="/repo-name/">` tag resolves GitHub Pages project-page subpath routing; test the deployed skeleton before authoring any content.

**Major components:**
1. **Session page HTML** — semantic content markup, quiz mount point (`<div data-quiz-src="...">`), exercise link block; owns content only
2. **Quiz engine (`quiz.js`)** — fetches JSON, renders question cards, evaluates answers, displays feedback; no `localStorage` (in-session knowledge check, not gradebook)
3. **Navigation (`nav.js`)** — sidebar active-state, prev/next links; reads URL, writes `aria-current` and `.active` class
4. **Shared CSS layers** — `tokens.css` owns all custom properties; components reference tokens; no inline styles in HTML
5. **Exercise links** — plain anchor tags to one public GitHub exercise repo; no JS component needed

### Critical Pitfalls

1. **Teaching POM before flat tests are mastered** — POM introduced before Sessions 5–6 causes learners to follow templates mechanically without understanding the test inside them. Guard: Sessions 1–5 are POM-free; POM is introduced explicitly as the solution to a pain point (duplicate locators) learners have already experienced.

2. **`await` treated as boilerplate syntax rule** — engineers learn "put await before Playwright calls" and then omit it in control flow, helper functions, and assertions. Results in silent race conditions and tests that pass locally but fail in CI. Guard: teach the Promise mental model before any Playwright code; ship `@typescript-eslint/no-floating-promises` in the starter repo from Session 1; demonstrate a missing-await failure live in Session 2; include a "find the bug" missing-`await` exercise.

3. **C# runtime type model applied to TypeScript** — engineers expect `instanceof` on interfaces and type assertions to validate data. TypeScript types are erased after compilation. Guard: Session 1 must show the compiled JS output of a typed file and state explicitly that TypeScript types exist only at compile time.

4. **Hardcoded wait anti-patterns from Selenium/C# habits** — `page.waitForTimeout(2000)`, `Thread.Sleep` equivalents. Makes tests slow, fragile, and masks real problems. Guard: Session 3–4 demonstrates Playwright's auto-waiting model live; `waitForTimeout` is taught as a debugging-only tool; include a "code review" exercise identifying wait anti-patterns.

5. **GitHub Pages base URL 404s on first deployment** — root-relative paths (`/css/style.css`) work locally and break silently on project-page subdirectory deployments. Guard: deploy the unstyled skeleton to GitHub Pages before authoring any session content; use `<base href="/repo-name/">` or document-relative paths exclusively.

---

## Implications for Roadmap

Based on the combined research, the natural build order is driven by two orthogonal concerns: (a) the site infrastructure must be validated on GitHub Pages before content is authored (Pitfall 5 and Pitfall 12); and (b) the course curriculum has a strict linear dependency chain with a hard pedagogical gate at Session 6 where POM begins (Pitfall 1). These two streams can be built in parallel but the site infrastructure stream must complete Phase 1 before any session content pages are authored.

### Phase 1: Site Infrastructure and Deploy Skeleton

**Rationale:** Pitfall 5 (GitHub Pages base URL) and Pitfall 12 (visual inconsistency across sessions) both demand that the CSS token system, HTML template, and working GitHub Pages deploy exist before any content is written. Discovering path issues after 12 pages exist causes rework proportional to session count.

**Delivers:** A deployed GitHub Pages skeleton — `index.html`, one blank session page template, the full CSS layer stack, `nav.js` with working active-state, and confirmation that assets load correctly on the live Pages URL.

**Addresses:** Mobile-readable layout, consistent visual style, navigation prev/next (infrastructure only).

**Avoids:** Pitfall 5 (GitHub Pages 404s), Pitfall 12 (visual inconsistency).

**Research flag:** Standard patterns — skip phase research.

---

### Phase 2: Exercise Infrastructure (Codespaces + Starter Repo)

**Rationale:** The exercise repo, `devcontainer.json`, and per-session starter files must exist before learners see Session 1 content. Students who encounter a broken exercise link or setup failure in Session 1 abandon the course. Independent track from site content; can be built in parallel with Phase 1.

**Delivers:** GitHub exercise repo with `exercises/session-00/` through `exercises/session-06/` directories, `package.json`, `playwright.config.ts`, `@typescript-eslint/no-floating-promises` ESLint rule active, `devcontainer.json` pointing to `mcr.microsoft.com/playwright:latest`, VS Code Playwright extension pre-configured, `session-00-starter` through `session-06-complete` branches.

**Addresses:** Runnable starter kit, environment setup guide (Session 0), public exercise repo with per-session branches.

**Avoids:** Pitfall 2 (missing-await — ESLint rule prevents from day one), Pitfall 13 (unstable apps — Swag Labs locked as practice app).

**Research flag:** Standard patterns — skip phase research. Official Playwright Docker image and devcontainer spec are well-documented.

---

### Phase 3: MVP Course Content — Sessions 0–6

**Rationale:** Sessions 0–6 are the complete transformation from "zero TypeScript" to "first page object." FEATURES.md recommends explicit deferral of Sessions 7–12 until 0–6 are validated with real learners. The strict session order within this phase is non-negotiable: TypeScript primer before async/await, flat tests for 4 sessions before POM, locator hierarchy established once and not revised.

**Delivers:**
- Session 0: Environment setup guide (Codespaces link, Node, VS Code, Playwright install)
- Session 1: TypeScript for C# developers (types, classes, async/await mental model, type erasure demo)
- Session 2: First Playwright test + async/await (test anatomy, `expect`, `page.goto`, config basics)
- Session 3: Locators — `getByRole`/`getByLabel` first, CSS fallback, XPath last resort; Playwright Inspector
- Session 4: Assertions and auto-waiting (web-first assertions, retry model, `waitForTimeout` anti-pattern)
- Session 5: Form interactions and full Swag Labs checkout flow (flat tests, no POM)
- Session 6: First POM — `LoginPage` and `InventoryPage` classes; tests refactored to use them
- C# to TypeScript cheat sheet reference page
- In-page quizzes for Sessions 2, 3, 4 (scenario-based)
- Session project assignments for Sessions 2, 4, 6

**Addresses:** All table stakes features, incremental project thread (Sessions 2–6 build the same Swag Labs suite), C# bridge callouts, "why this matters" framing per session.

**Avoids:** Pitfall 1 (POM deferred to Session 6), Pitfall 2 (async mental model Session 2 before Playwright code), Pitfall 3 (type erasure Session 1), Pitfall 4 (auto-wait demo Sessions 3–4), Pitfall 6 (locator hierarchy established Session 3 and never revised), Pitfall 10 (max 3 new concepts per session).

**Research flag:** Content-heavy — may benefit from phase research on Session 6 POM introduction and Session 8 fixtures pedagogy. Curriculum structure is HIGH confidence; individual session pacing is MEDIUM and should be dry-run with a sample learner before full publication.

---

### Phase 4: Extended Course Content — Sessions 7–12

**Rationale:** Build only after Sessions 0–6 are validated with real learners. Sessions 7–12 introduce conceptually harder material (fixtures as DI, API testing, anti-flakiness diagnosis, CI context) that depends on POM foundations from Session 6.

**Delivers:**
- Session 7: Multi-page POM + test data separation (`/pages`, `/tests`, `/data` folder structure)
- Session 8: Fixtures — typed fixtures extending `test`; DI analogy from C#; replaces `beforeEach` boilerplate
- Session 9: `playwright.config.ts` in depth, environments, HTML reporter
- Session 10: API testing (`request` fixture, RESTful Booker app); hybrid API setup + UI assertion tests
- Session 11: Anti-flakiness audit — fix a provided flaky test suite; test isolation; retry logic
- Session 12: Capstone framework review; next-steps overview; CI/CD mention (view-only)

**Addresses:** Fixtures-as-DI differentiator, anti-flakiness instruction, configuration management, API testing, capstone deliverable.

**Avoids:** Pitfall 8 (Reqnroll false equivalences — fixtures session must include explicit "unlike Reqnroll" framing), Pitfall 11 (shared test state — reinforced in Session 11), Pitfall 10 (session scope discipline maintained throughout).

**Research flag:** Session 8 (fixtures) and Session 10 (API testing) may benefit from `/gsd:research-phase` for fixture composition patterns and the RESTful Booker exercise design.

---

### Phase 5: Polish and Launch Preparation

**Rationale:** Functional before beautiful. Applies deferred items from the MVP recommendation after the full curriculum is validated.

**Delivers:** Fully responsive layout, copy-to-clipboard on all `<pre>` blocks, `syntax.css` final pass with `github-dark` theme, quizzes expanded to all sessions, exercise link visual treatment, launch readiness.

**Research flag:** Standard patterns — skip phase research. Pure execution of established components.

---

### Phase Ordering Rationale

- Phases 1 and 2 are prerequisites for all content phases and can run in parallel with each other.
- Phase 3 (Sessions 0–6) is the only content gate before launch. Phase 4 is explicitly deferred until Phase 3 is validated — this is a research-backed MVP decision.
- The strict session ordering within Phase 3 is non-negotiable and follows directly from the pitfall research: TypeScript primer before async/await, flat tests for 4 sessions before POM.
- Phase 5 polish is deferred from Phase 3 to prevent scope creep during the highest-risk content authoring work.

---

### Research Flags

**Phases needing deeper research during planning:**
- **Phase 3, Session 6–8 (POM and fixtures):** Fixture composition patterns for C# DI analogy benefit from concrete exercise design research. No direct Reqnroll equivalent exists to bridge from.
- **Phase 4, Session 10 (API testing):** RESTful Booker exercise design. App stability is MEDIUM confidence; specific exercise scoping is unvalidated.

**Phases with standard patterns (skip research-phase):**
- **Phase 1 (site infrastructure):** Pico CSS + GitHub Pages + vanilla JS are fully documented.
- **Phase 2 (exercise infrastructure):** Official Playwright Docker image and devcontainer spec have official tutorials and reference templates in the Playwright-FYI org.
- **Phase 5 (polish):** Pure execution of established patterns.

---

## Confidence Assessment

| Area | Confidence | Notes |
|------|------------|-------|
| Stack | HIGH | Every tool verified against official docs with specific versions. No speculative choices. |
| Features | HIGH for curriculum structure; MEDIUM for practice-app edge cases | Session map sourced from Playwright docs, multiple Udemy course audits, and learning science research. Swag Labs stability is empirically good but externally controlled. |
| Architecture | HIGH | Flat-file static site patterns are well-established. GitHub Pages constraints are documented. Component boundaries are clean. |
| Pitfalls | HIGH | Sourced from Playwright official docs, ESLint integration guides, async mental model research, and documented teaching failure patterns. Cross-referenced across multiple sources. |

**Overall confidence:** HIGH

### Gaps to Address

- **Session pacing validation:** Each session is scoped to 2 hours. Pitfall 10 warns that designers consistently over-estimate exercise throughput. Run a dry-run of Sessions 1–3 with one engineer from the target audience before committing the full content schedule.

- **Swag Labs stability:** Primary practice app (`saucedemo.com`) is used Sessions 2–8 and is externally controlled. Document the exact user flows and expected states so exercises can be quickly repaired if the app changes. Identify Playwright TodoMVC as a fallback for locator and assertion exercises.

- **Codespaces free tier for self-paced learners:** The 60 free hours/month assessment assumes instructor-led sessions. Self-paced learners may consume quota differently. Include a Session 0 note advising students to stop Codespaces when not in use.

---

## Sources

### Primary (HIGH confidence)
- Playwright official docs (locators, POM, fixtures, best practices, Docker image): https://playwright.dev/docs/
- Pico CSS v2.1.1 official docs: https://picocss.com/
- Highlight.js 11.11.1 official: https://highlightjs.org/
- TypeScript official docs (OOP guide for C#/Java devs): https://www.typescriptlang.org/docs/handbook/typescript-in-5-minutes-oop.html
- GitHub Pages official docs: https://docs.github.com/en/pages
- GitHub Codespaces official docs: https://docs.github.com/en/codespaces
- Playwright ESLint no-floating-promises guide: https://dev.to/playwright/catch-missing-await-calls-in-playwright-tests-with-eslint-5fid
- Playwright actionability / auto-waiting docs: https://playwright.dev/docs/actionability

### Secondary (MEDIUM confidence)
- Playwright-FYI Codespaces template: https://github.com/Playwright-FYI/playwright-learn-codespaces
- Playwright fixtures complete guide (Medium/Javarevisited, Dec 2025): https://medium.com/javarevisited/playwright-fixtures-a-complete-guide-for-scalable-test-automation-e41446872abb
- BrowserStack Playwright fixtures guide (2026): https://www.browserstack.com/guide/fixtures-in-playwright
- TypeScript is Like C# async/await comparison: https://typescript-is-like-csharp.chrlschn.dev/pages/basics/async-await.html
- Incremental project-based learning (ResearchGate, 2016): https://www.researchgate.net/publication/314275710
- Going Buildless (Max Böck): https://mxb.dev/blog/buildless/
- GitHub Pages relative paths: https://www.codestudy.net/blog/github-pages-and-relative-paths/
- Playwright common mistakes (TestDino): https://testdino.com/blog/playwright-mistakes/
- Type erasure in TypeScript (FreeCodeCamp): https://www.freecodecamp.org/news/what-is-type-erasure-in-typescript/

### Tertiary (LOW confidence — validate during implementation)
- Practice app stability claims (DemoDazzle 2025, Placement Preparation 2026): app stability claims not independently verifiable; Swag Labs treated as stable based on widespread community use
- QuizLib abandoned status: confirmed from GitHub commit history (last commit 2017): https://github.com/ALPSquid/quizlib

---
*Research completed: 2026-04-07*
*Ready for roadmap: yes*
