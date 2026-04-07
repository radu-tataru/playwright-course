# Feature Landscape

**Domain:** Static online training course — Playwright + TypeScript for QA engineers
**Audience:** Manual QA engineers with C#+Reqnroll background, no JS/TS experience
**Researched:** 2026-04-07
**Overall confidence:** HIGH for course structure; MEDIUM for specific practice-app recommendations

---

## Table Stakes

Features learners expect. Missing = the course feels incomplete, unprofessional, or disengaging.

| Feature | Why Expected | Complexity | Notes |
|---------|--------------|------------|-------|
| Clear session-by-session syllabus visible upfront | Learners need to know what they're getting into and how long to commit | Low | Single overview page with session titles and outcomes |
| Working code samples on every concept page | Learners copy-adapt-run; walls of text without code cause dropout | Low | Inline `<pre><code>` blocks, syntax-highlighted |
| Runnable starter kit / scaffold repo | Engineers expect to clone and immediately run, not fight setup | Medium | GitHub repo with `package.json`, `playwright.config.ts`, folder structure pre-wired |
| Clear environment setup instructions (Session 0 or pre-read) | Environment failures in Session 1 destroy confidence and trust; block all progress | Low | Node.js, VS Code, Playwright install steps; platform-specific notes (Windows primarily) |
| In-page knowledge-check quizzes | Signals to learners whether they understood; breaks up reading | Medium | Static HTML + client-side JS; no backend needed; immediate right/wrong feedback |
| Session project assignments with acceptance criteria | Accountability and deeper practice beyond reading; required for skill transfer | Low (content) / Medium (design) | Written instructions; clear "done when..." criteria; no automated grading |
| Consistent mental model bridge: C#/Reqnroll → Playwright/TypeScript | This audience knows one paradigm; without explicit mapping they translate blindly and make errors | Low (content) | Callout boxes on every relevant concept: "In Reqnroll you did X — here's the Playwright equivalent" |
| Explicit TypeScript primer (tailored to C# devs) | The audience has zero JS/TS experience; dropping them into Playwright without TS foundations causes confusion | Medium | Dedicated early session or pre-session module covering types, interfaces, modules, async/await from a C# perspective |
| Async/await explanation with C# comparison | `await` in TS looks identical to C# but behaves differently (single-threaded event loop vs ThreadPool); a silent bug source | Low (content) | Dedicated section; must address: no `.Result`, no blocking, Promises vs Tasks |
| Navigation between sessions (prev/next) | Learners work linearly; dead-end pages break flow | Low | HTML links in consistent footer/header |
| Copy-to-clipboard on code blocks | Friction killer; engineers paste code constantly | Low | Small JS button on `<pre>` blocks |
| Mobile-readable layout | Learners review material on phones between sessions | Low-Medium | Responsive CSS; not a full mobile-first redesign, just readable |

---

## Differentiators

Features that meaningfully improve learning outcomes above the baseline. Not universally present in competing courses.

| Feature | Value Proposition | Complexity | Notes |
|---------|-------------------|------------|-------|
| Incremental project thread: same app across all sessions | Each session adds a piece to the same evolving POM framework — learners feel cumulative progress, not disconnected exercises | High (curriculum design) | Requires careful sequencing so each session genuinely extends the previous one; the "red thread" is the biggest differentiator |
| Explicit C# ↔ TypeScript cheat sheet page | A single reference page mapping C# types, constructs, and idioms to TypeScript equivalents; bookmarkable | Low | Covers: `string`/`number`/`boolean`, classes, interfaces, access modifiers, `async Task` → `async Promise`, null handling |
| Mental model mapping: Reqnroll concepts → Playwright concepts | Beyond syntax; maps the testing philosophy | Low (content) | Gherkin `Scenario` ≈ `test()` block; Step Definition ≈ test body; `[Binding]` class ≈ Page Object; `ScenarioContext` ≈ Playwright fixtures; `Before`/`After` hooks ≈ `beforeEach`/`afterEach` then fixtures |
| "Why this matters" framing per session | Adult learners need relevance before engagement; abstract concepts taught without motivation disengage quickly | Low | Short intro paragraph per session connecting the topic to real-world test maintenance pain |
| Deliberate anti-flakiness instruction | Most beginners write fragile tests; teaching locator hygiene and auto-wait understanding early prevents months of rework | Medium (content) | Explicit session or subsection on: avoid `page.waitForTimeout()`, prefer role/label locators, understand retry-ability |
| Locator strategy hierarchy taught explicitly | Most courses teach all selectors equally; this course should teach ARIA/role selectors first, CSS second, XPath last | Low (content) | Aligns with Playwright best practices and accessibility awareness; different from courses that start with XPath |
| Fixtures as the C# DI/IoC analogy | Playwright fixtures are harder to grasp without a mental model; C# developers understand dependency injection — mapping fixture composition to constructor injection accelerates understanding | Low (content) | Taught after basic hooks so learners see the problem fixtures solve |
| Session-start "what you'll have at the end" box | Sets concrete expectations; combats the feeling of "did I learn anything today?" | Low | Visual callout box at top of each session page |
| Annotated "before/after refactoring" examples | Show the same test before and after applying POM; the transformation makes the benefit concrete | Low-Medium | Paired code blocks with callouts explaining each change |
| Public GitHub exercise repo with per-session branches | Learners who fall behind can checkout the session-N branch and continue without being stuck on their own broken code | Medium | Branches: `session-00-starter`, `session-01-complete`, etc. |

---

## Anti-Features

Things to deliberately NOT build. Each has a reason and a preferred alternative.

| Anti-Feature | Why Avoid | What to Do Instead |
|--------------|-----------|-------------------|
| BDD/Gherkin in Playwright exercises | The audience knows Gherkin but the course goal is native Playwright style; mixing Gherkin with `test()` creates confusion and a false sense that Playwright needs BDD wrappers | Explicitly acknowledge that Playwright can integrate with Cucumber/Reqnroll, but teach native `test()` / `test.describe()` style. Add a callout: "You know Gherkin — Playwright doesn't need it, but here's how the concepts map." |
| Video lectures | A static site cannot embed well-produced video without an external host; video production is high effort and becomes stale quickly | Rely on well-structured written content with code samples. Consider supplementary links to official Playwright YouTube demos but do not produce original video. |
| Automated grading of session projects | Requires a backend and introduces maintenance overhead; defeats the static site constraint | Acceptance criteria rubrics that learners self-assess or a facilitator reviews manually |
| Login / user accounts / progress tracking | Backend dependency; violates the static site constraint and adds GDPR complexity | Learners track their own progress; quizzes give immediate self-assessment |
| JavaScript-only exercises alongside TypeScript exercises | Creates confusion about when to use which; the audience has C# background and TypeScript is explicitly more comfortable for them | TypeScript throughout, with a one-time note explaining that TypeScript is a superset and JS files can coexist |
| Coverage of Jest / Vitest / other test runners | Scope creep; the course is about Playwright's built-in test runner, not the broader JS testing ecosystem | Stay in `@playwright/test`; mention at end of course that Playwright can be used with Jest, but don't teach it |
| Teaching both headed and headless deeply | Beginners get confused by the distinction early; headless is the runtime concern, not the learning concern | Default to headed mode early (so learners see what's happening), switch to headless in the CI/CD mention at the end |
| Coverage of mobile emulation, video recording, tracing in depth | These are advanced features that distract from the POM framework goal | Brief mention in the "what else Playwright can do" section; not in exercises |
| Parallel test execution configuration | Requires understanding of test isolation that beginners don't have yet; causes confusing failures | Teach serial execution by default; note that parallelism is enabled by default and explain how to disable it for learning |
| XPath-first locator teaching | XPath is fragile, verbose, and not recommended in Playwright best practices | Teach `getByRole`, `getByLabel`, `getByText` first; CSS selectors second; XPath as a last-resort tool |
| Internal/proprietary practice applications | Create access problems, change without notice, and can't be referenced in assignments | Use only public, stable demo apps |

---

## Session Curriculum: Recommended 10-12 Sessions

### Audience Prerequisites
- OOP concepts (classes, methods, inheritance, interfaces) — already solid from C#
- BDD/Gherkin test writing — already solid from Reqnroll
- No JavaScript or TypeScript experience
- No Node.js experience

### Session Map

**Session 0 (Pre-work, async) — Environment Setup**
- Goal: Node.js, VS Code + extensions, cloned repo, first `npx playwright test` passes
- Deliver: A green test run screenshot
- Bridge: "Like NuGet but for JavaScript: npm packages"
- Note: This must succeed before Session 1 or the whole course stalls; treat as a mandatory gate

**Session 1 — TypeScript for C# Developers**
- Goal: Read and write basic TypeScript; understand how it differs from and resembles C#
- Topics: types, `string`/`number`/`boolean`, `interface` vs C# `interface`, `class`, access modifiers, `import`/`export` vs `using`, template literals vs string interpolation, `null` vs `undefined`
- Deliver: A TypeScript file with a typed class they've written themselves
- Bridge: Explicit C# ↔ TypeScript syntax table; `interface` nearly identical, `class` nearly identical
- Complexity: Medium (unfamiliar syntax, but familiar concepts)

**Session 2 — First Playwright Test + Async/Await**
- Goal: Write, run, and understand the anatomy of a Playwright test
- Topics: `test()`, `test.describe()`, `expect()`, `page.goto()`, `async/await` in TypeScript, `playwright.config.ts` basics, choosing a browser
- Deliver: 3-5 passing tests against the practice app's login page
- Bridge: `test('name', async () => { ... })` ≈ `[When("...")]` step definition; `expect(x).toBe(y)` ≈ `Assert.Equal(y, x)` in NUnit/xUnit; `async/await` looks the same as C# but is single-threaded (event loop, not ThreadPool)
- Practice app: Swag Labs (saucedemo.com) — stable, login-gated, realistic
- Complexity: Medium

**Session 3 — Locators: Finding Elements Reliably**
- Goal: Locate elements using Playwright's recommended strategies; understand why locator choice matters
- Topics: `getByRole`, `getByLabel`, `getByText`, `getByPlaceholder`, `getByTestId`; CSS selectors; chaining locators; why XPath is last resort; Playwright Inspector and codegen as learning tools
- Deliver: Rewrite Session 2 tests using better locators
- Bridge: "In Reqnroll you trusted that the dev had IDs in the HTML — Playwright gives you locators that survive UI changes"
- Complexity: Low-Medium

**Session 4 — Assertions and Auto-Waiting**
- Goal: Write meaningful assertions; understand Playwright's retry-and-wait model
- Topics: `expect(locator).toBeVisible()`, `.toHaveText()`, `.toHaveValue()`, `.toBeEnabled()`; hard vs soft assertions; auto-waiting vs explicit waits; why `page.waitForTimeout()` is an anti-pattern; `expect.configure` timeouts
- Deliver: Tests that assert meaningful state, not just "page loaded"
- Bridge: Assertion style is close to NUnit/xUnit FluentAssertions; the key difference is that Playwright assertions retry automatically — no manual `Thread.Sleep()` needed
- Complexity: Medium

**Session 5 — Interacting with Forms and UI Elements**
- Goal: Automate realistic user interactions beyond click-and-navigate
- Topics: `fill()`, `click()`, `check()`, `selectOption()`, `press()`, file uploads, keyboard interactions, hover; dropdowns; date pickers; dialogs (`page.on('dialog', ...)`)
- Deliver: Full end-to-end checkout flow on Swag Labs
- Bridge: "In Reqnroll your step definitions called helper methods — those helper methods are exactly what we'll put in page objects next session"
- Complexity: Low-Medium

**Session 6 — Introduction to Page Object Model**
- Goal: Understand why POM exists; build first page object
- Topics: DRY principle in tests; what a page object encapsulates; creating a `LoginPage` class; locators as class properties; actions as class methods; instantiating page objects in tests
- Deliver: `LoginPage` and `InventoryPage` classes; tests refactored to use them
- Bridge: "A Page Object is exactly like a C# class you'd write to wrap a service — it has private fields (locators) and public methods (actions). It's the same OOP you already know."
- Complexity: Medium

**Session 7 — POM: Multi-Page Framework + Test Data**
- Goal: Extend POM to multiple pages; separate test data from logic
- Topics: Multiple page objects communicating; constructor injection of `page`; test data objects/interfaces; constants files; avoiding magic strings; folder structure (`/pages`, `/tests`, `/data`)
- Deliver: 3-page POM covering login → inventory → cart → checkout
- Bridge: "This is like your Reqnroll project's step binding files, but without the BDD glue — cleaner, more direct"
- Complexity: Medium-High

**Session 8 — Fixtures: Reusable Setup and Teardown**
- Goal: Replace `beforeEach` copy-paste with composable fixtures
- Topics: Playwright fixtures anatomy; extending `test` with custom fixtures; fixture scope (test vs worker); passing page objects via fixtures; why fixtures over `beforeEach` for reuse
- Deliver: A `fixtures.ts` that provides pre-authenticated pages; tests that use it without login boilerplate
- Bridge: "Fixtures are like C# constructor injection / DI container — you declare what you need, Playwright provides it. `beforeEach` is like putting setup logic in the test class constructor: it works but doesn't compose."
- Complexity: High (conceptually new; no direct Reqnroll equivalent)

**Session 9 — Configuration, Environments, and Reporters**
- Goal: Make the framework configurable across environments; produce readable reports
- Topics: `playwright.config.ts` in depth; `baseURL`; projects (browser matrix); environment variables for credentials; HTML reporter; `--reporter` flag; screenshot on failure
- Deliver: Config supporting `staging` and `prod` environments; HTML report generated locally
- Bridge: "Like your app.config / appsettings.json in C# — externalize what changes between environments"
- Complexity: Low-Medium

**Session 10 — API Testing + Hybrid Tests**
- Goal: Use Playwright for API-level setup and teardown; understand when to use UI vs API
- Topics: `request` fixture; `apiRequestContext`; `GET`/`POST`/`DELETE`; creating test data via API; combining API setup with UI assertions; when to skip UI for speed
- Deliver: Tests that create a booking via API, then verify it in the UI (using RESTful Booker)
- Practice app switch: RESTful Booker (restful-booker.herokuapp.com) — REST CRUD, schema validation
- Complexity: Medium

**Session 11 — Anti-Flakiness and Test Isolation**
- Goal: Identify and fix common flakiness sources; write tests that can run independently
- Topics: Test isolation (no shared state); idempotent test data; retry logic; `expect` timeout tuning; common anti-patterns review (hard-coded waits, order-dependent tests, shared login state); `test.use()` overrides; `--workers 1` vs parallel
- Deliver: Audit and fix a provided flaky test suite
- Complexity: Medium-High (requires pattern recognition)

**Session 12 — Capstone: Complete POM Framework Review + Next Steps**
- Goal: Review and complete the full POM framework; understand what to learn next
- Topics: Full framework walkthrough; checklist review against POM best practices; intro to CI/CD mention (GitHub Actions yaml — view only, not built); what topics exist beyond the course (visual regression, auth state, API mocking, Playwright component testing)
- Deliver: A complete, reviewable POM framework repo they own and can demonstrate
- Bridge: "Your Reqnroll project had a framework someone else built. You just built your own."
- Complexity: Low (synthesis, not new content)

---

## Feature Dependencies

```
Session 0 (env setup)
  └─→ Session 1 (TypeScript basics)
        └─→ Session 2 (first test + async/await)
              └─→ Session 3 (locators)
                    └─→ Session 4 (assertions + auto-wait)
                          └─→ Session 5 (form interactions)
                                └─→ Session 6 (first POM)
                                      └─→ Session 7 (multi-page POM + test data)
                                            └─→ Session 8 (fixtures)
                                                  ├─→ Session 9 (config + reporters)
                                                  └─→ Session 10 (API testing)
                                                        └─→ Session 11 (anti-flakiness)
                                                              └─→ Session 12 (capstone)

Quiz system (static HTML + JS)
  └─→ Exists independently per page; no cross-session dependency

GitHub exercise repo (per-session branches)
  └─→ Required from Session 1 onward; must exist before course launch

C# ↔ TypeScript cheat sheet
  └─→ Reference page; linked from Sessions 1-8 as relevant

Mental model mapping callout boxes
  └─→ Content within session pages; no infrastructure dependency
```

---

## Practice App Recommendations

| App | URL | Best For | Sessions |
|-----|-----|----------|----------|
| Swag Labs (Sauce Labs demo) | https://www.saucedemo.com | Login flows, product browsing, cart, checkout; stable and realistic | Sessions 2-8 |
| RESTful Booker | https://restful-booker.herokuapp.com | REST CRUD API + UI; API + UI hybrid tests | Session 10 |
| Playwright TodoMVC demo | https://demo.playwright.dev/todomvc | Simple state-based UI; good for locators and assertions exercises | Sessions 3-4 as supplement |
| DemoQA (optional) | https://demoqa.com | Complex widgets: drag-and-drop, date pickers, iframes | Session 5 supplements |

**Primary recommendation: Swag Labs for Sessions 2-8.** It is stable, publicly accessible, has realistic user flows (login, browse, cart, checkout), and many existing Playwright examples exist for reference if learners get stuck. Using a single app for most of the course reinforces the "incremental project" differentiator — learners are extending the same test suite, not starting fresh each session.

---

## MVP Recommendation

For a first-deliverable version of the course that validates whether the content works before polishing everything:

**Build first (core learning path):**
1. Sessions 1-6 content pages with C# bridge callouts
2. GitHub exercise repo with `session-01-complete` through `session-06-complete` branches
3. In-page quizzes for Sessions 2, 3, 4 (where concept retention matters most)
4. Session project assignments for Sessions 2, 4, 6
5. C# ↔ TypeScript cheat sheet reference page
6. Environment setup guide (Session 0)

**Defer to later iterations:**
- Sessions 7-12 (build after validating that early sessions work)
- Full HTML reporter section (needs real framework output to demonstrate)
- API testing session (requires a separate mental model shift; validate POM first)
- Mobile-readable polish (functional over beautiful for MVP)

**Rationale:** Sessions 1-6 cover the complete learning arc from "zero TypeScript" to "first page object." This is the core transformation. If learners disengage before Session 6, the rest of the curriculum design doesn't matter. Validate the first half, then build the second.

---

## Sources

- Playwright official docs — locators, POM, fixtures, best practices: https://playwright.dev/docs/locators, https://playwright.dev/docs/pom, https://playwright.dev/docs/test-fixtures, https://playwright.dev/docs/best-practices
- TypeScript is Like C# — async/await comparison: https://typescript-is-like-csharp.chrlschn.dev/pages/basics/async-await.html
- Playwright vs SpecFlow BDD framework comparison: https://supatest.ai/blog/playwright-vs-specflow
- Demo sites for automation testing (DemoDazzle, 2025): https://demodazzle.com/blog/demo-sites-for-automation-testing
- Practice sites for Playwright (Placement Preparation, 2026): https://www.placementpreparation.io/blog/best-websites-to-practice-automation-testing/
- Playwright fixtures complete guide (Medium / Javarevisited, Dec 2025): https://medium.com/javarevisited/playwright-fixtures-a-complete-guide-for-scalable-test-automation-e41446872abb
- Online learner dropout research (Frontiers in Psychology, 2022): https://www.frontiersin.org/articles/10.3389/fpsyg.2022.902070/full
- Incremental project-based learning (ResearchGate, 2016): https://www.researchgate.net/publication/314275710_The_Incremental_Teaching_Project_Design_for_Project-Based_Learning_and_Its_Application_in_Java_Programming_Course
- Udemy course curriculum references: https://www.udemy.com/course/playwright-from-zero-to-hero/, https://www.udemy.com/course/mastering-playwright-test-automation-with-typescript/
- BrowserStack Playwright fixtures guide (2026): https://www.browserstack.com/guide/fixtures-in-playwright
- OrangeHRM Playwright TypeScript POM example: https://github.com/tooploox/orangehrm-qa-playwright-practice
