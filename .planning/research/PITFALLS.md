# Domain Pitfalls

**Domain:** Playwright TypeScript course for C#+Reqnroll QA engineers (static site, GitHub Pages)
**Researched:** 2026-04-07

---

## Critical Pitfalls

These mistakes cause rewrites, course re-dos, or engineers leaving the course unable to write working tests.

---

### Pitfall 1: Teaching Page Object Model Before Engineers Can Write a Working Test

**What goes wrong:** Courses introduce POM (classes, constructors, page imports) before learners can reliably write and run a basic `test()` block. Learners are cognitively overloaded by abstraction before they have any concrete referent. They follow the pattern mechanically without understanding what problem it solves. When something breaks, they cannot debug it because they do not understand what they are debugging.

**Why it happens:** POM is the "real" pattern so course designers front-load it to seem professional. The result is the opposite — engineers copy-paste POM boilerplate without understanding the tests inside it.

**Consequences:** Engineers can reproduce the course examples but cannot write a new test from scratch. The POM becomes a black box. Confidence collapses at the first exercise that deviates from the template.

**Warning signs:**
- Session content introduces classes and constructors before `test()` and `expect()` are demonstrated
- First exercises ask learners to fill in a POM template rather than write a raw test
- Learners ask "where do I put this?" rather than "what should this do?"

**Prevention:** Spend at minimum 2 full sessions writing flat tests (no POM) against a real app before introducing any abstraction. Engineers must be able to write `test('title', async ({ page }) => { ... })` from memory before POM is introduced. Introduce POM as the solution to a pain point they have already experienced (duplicate locators, repeated `goto` calls), not as the starting point.

**Phase mapping:** Sessions 1–4 should be POM-free. Introduce POM only after engineers have written and debugged flat tests end-to-end. POM introduction is appropriate at sessions 5–6.

---

### Pitfall 2: Treating "await" as Boilerplate Instead of Teaching the Async Mental Model

**What goes wrong:** Course examples show `await page.click(...)` and engineers learn to prepend `await` as a syntax rule ("put await before Playwright calls") without understanding why. They then omit `await` in control flow paths, inside helper functions, or when assigning results. Tests pass locally by accident (fast machines, warm caches) and fail in CI.

**Why it happens:** It is easier to teach the rule than the concept. The rule works 80% of the time, which is enough to get through exercises but not enough for real-world use.

**Consequences:** Missing `await` causes silent race conditions. The test proceeds before the action completes, producing failures that look like element-not-found or wrong assertion value. These are extremely hard to debug without async understanding. They also manifest as flaky tests (pass sometimes, fail sometimes) which erode trust in the test suite.

**Warning signs:**
- Learners write `const element = page.locator(...)` and then try to call methods on the result synchronously
- Helper functions return `void` instead of `Promise<void>`
- Tests pass locally but fail in CI pipelines
- Learners add `waitForTimeout` to "fix" a failing test rather than diagnosing the missing await

**Prevention:**
- Devote the first async session (Session 2 or 3) entirely to the Promise mental model before writing Playwright code. Use a non-Playwright example: `fetch()` or `setTimeout()` wrapped in a Promise.
- Explicitly contrast: "C# `async Task` = TypeScript `async` function returning `Promise<void>`"
- Demonstrate what happens when `await` is omitted — show the pending Promise in the console.
- Introduce the `@typescript-eslint/no-floating-promises` ESLint rule early and explain it as a safety net, not a bureaucracy.
- Frame rule as: "If a Playwright method has `await` in the docs, missing it means your test lies."

**Phase mapping:** Sessions 2–3 must establish the async mental model. Session 4 (first real test writing) should explicitly revisit it. ESLint rule should be in the starter repo from Session 1.

---

### Pitfall 3: C# Type System Mental Model Applied to TypeScript at Runtime

**What goes wrong:** Engineers from C# expect TypeScript types to behave like C# types at runtime. They attempt `instanceof` checks on generic types, expect `typeof myObj` to return the class name, and are confused when a TypeScript interface provides no runtime protection. They may write code that compiles cleanly but behaves incorrectly because they relied on a type constraint that TypeScript erased.

**Why it happens:** TypeScript's syntax is visually close to C#. Classes, interfaces, generics, access modifiers — all look familiar. But TypeScript is a compile-time overlay on JavaScript. After `tsc` runs, types are gone. This is "type erasure" and it has no equivalent in C#.

**Consequences:**
- Runtime errors that the engineer expects TypeScript to prevent
- Confusion about why `typeof` returns `"object"` for class instances
- Incorrect use of generics expecting runtime type information
- Structural typing surprises: an object accidentally satisfies an interface it was never intended to implement

**Warning signs:**
- Learners ask "why doesn't TypeScript catch this at runtime?"
- Learners write `if (x instanceof MyInterface)` (interfaces do not exist at runtime)
- Learners expect a type assertion (`as MyType`) to perform data validation

**Prevention:**
- Session 1 TypeScript intro must include an explicit slide/section: "TypeScript = compile-time only. After compilation, it is plain JavaScript."
- Demonstrate the compiled output of a typed file to show types disappearing.
- Bridge to C#: "Think of TypeScript types like C# XML documentation comments — helpful for you as a developer, invisible to the runtime."
- For Playwright-specific work: engineers rarely need runtime type inspection, so this can be taught as "types help you write code, they do not protect you at runtime."

**Phase mapping:** Session 1 TypeScript foundations. Must be addressed before any async or Playwright content.

---

### Pitfall 4: Migrating Selenium/Manual Tester Wait Habits into Playwright

**What goes wrong:** Engineers with any prior browser automation exposure (or who Google Playwright problems and find Selenium answers) reach for explicit waits: `page.waitForTimeout(2000)`, `page.waitForSelector()`, or manual retry loops. These are either redundant (Playwright already auto-waits) or harmful (hardcoded sleeps mask real problems).

Engineers with no automation background but strong C# testing background may reach for `Thread.Sleep`-equivalent patterns from habit.

**Consequences:**
- Tests become slow and fragile
- Hardcoded timeouts pass on fast machines and fail on slow CI runners
- The actual root cause (missing `await`, wrong locator, wrong assertion) is hidden
- Engineers build a mental model of "Playwright needs help waiting" which is wrong and compounds over time

**Warning signs:**
- `waitForTimeout` appears in student exercises
- Tests have timeout values scattered throughout (500, 1000, 2000)
- A test passes after adding a timeout and the engineer considers it fixed

**Prevention:**
- Devote explicit course time (Sessions 3–4) to Playwright's auto-waiting model. Show the actionability checks Playwright performs before every action.
- Demonstrate live: write a test without any waits on a slow-loading element. Show that it works.
- Introduce `waitForTimeout` as a debugging tool only, never as production test code.
- Note the deprecation of `waitForSelector()` in favor of Locator API + auto-waiting.
- Include a "code review" exercise where students identify wait anti-patterns in a provided test file.

**Phase mapping:** Session 3 (auto-waiting deep dive). Reinforce in every session's exercise review.

---

### Pitfall 5: GitHub Pages Base URL Breaks All Internal Links and Assets

**What goes wrong:** The course site is developed locally at `http://localhost/` or opened as `file://`. All links and assets work. When deployed to GitHub Pages as a project site, the URL becomes `https://username.github.io/playwright-course/`. Any link or asset reference starting with `/` now resolves to `https://username.github.io/css/style.css` instead of `https://username.github.io/playwright-course/css/style.css`. Every CSS file, image, script, and internal page link returns 404.

**Why it happens:** Developers use root-relative paths (`/css/style.css`, `/session-02/index.html`) during local development because they feel clean and work locally. The GitHub Pages project subdirectory breaks all root-relative paths.

**Consequences:** Entire site is unstyled and navigation is broken on first deployment. Takes significant debugging time to diagnose if the cause is not known in advance.

**Warning signs:**
- Any `href` or `src` attribute starting with `/` in the source HTML
- Local development using `file://` rather than a local server (masks the problem)
- First GitHub Pages deployment shows unstyled pages with broken navigation

**Prevention:**
- Establish from the start: use document-relative paths exclusively (`../css/style.css`, `../session-02/index.html`) or paths relative to the repo root using a consistent folder structure.
- Alternatively, design the site to live at the repository root (`username.github.io`) using a User/Organization page rather than a Project page — this eliminates the subdirectory problem entirely.
- If using a project page, test deployment early (end of Phase 1 of course site build) before content is authored. A broken link on page 1 is far easier to fix than on page 12.
- Use a local server (VS Code Live Server, `python -m http.server`) during development, not `file://` open, to catch link issues early.

**Phase mapping:** Course site infrastructure phase (before any content is authored). Resolve path strategy before writing a single session page.

---

## Moderate Pitfalls

---

### Pitfall 6: CSS/XPath Locators Taught as the Default, Then Undone Later

**What goes wrong:** Course introduces `page.locator('div.container > button')` in early sessions because it mirrors what Selenium courses use and feels familiar. Later sessions then introduce `getByRole`, `getByLabel`, `getByTestId` as "better" alternatives, requiring learners to unlearn and rewrite earlier exercises.

**Prevention:**
- Teach `getByRole`, `getByLabel`, `getByText`, and `getByTestId` as the default from Session 1 locator content.
- Introduce CSS locators only as a fallback for elements that lack accessible attributes, and frame them explicitly as the fallback, not the primary tool.
- The Playwright documentation's own guidance backs this: prefer user-facing locators.

**Phase mapping:** Session 3 (locators introduction). Establish the hierarchy in the first locator session and never deviate from it.

---

### Pitfall 7: Exercises That Only Work on One Specific Browser/OS Configuration

**What goes wrong:** Exercises are authored and tested on one machine with one browser. Subtle dependencies on screen resolution, browser default fonts, or OS-specific rendering cause exercises to fail for some learners. This appears as a course bug when it is an environment assumption.

**Prevention:**
- All exercises must use `getByRole` / `getByLabel` / `getByTestId` locators, which are insensitive to rendering differences.
- The practice app must be a well-maintained public app (TodoMVC, Playwright's own demo app, Sauce Labs demo) that renders consistently.
- Exercise instructions must include a "run in headless mode" verification step so engineers confirm their solution works in CI-equivalent conditions, not just visually in a headed browser.

**Phase mapping:** Exercise design review before each session is published.

---

### Pitfall 8: Reqnroll Mental Model Creates False Equivalences

**What goes wrong:** The course rightly bridges from Reqnroll to Playwright, but overextended mapping creates confusion. Learners try to find the equivalent of Gherkin `Given/When/Then` in Playwright, attempt to write feature files, or expect tests to read like English. When the mapping breaks down (fixtures vs. `[Binding]` attribute, `test.describe` vs. scenario outlines), learners are confused by what they expected to be analogous.

**Prevention:**
- Use the bridge explicitly and then close it deliberately: "This is like Reqnroll's X — now here is how Playwright does the same job, and here is where the analogy ends."
- Do not leave the analogy open-ended. Each bridge metaphor must include an explicit "unlike Reqnroll, in Playwright..."
- Avoid implying Playwright is "Reqnroll without Gherkin" — the execution model, fixture system, and test lifecycle are genuinely different.

**Phase mapping:** Session 1 framing and any session that introduces fixtures (Session 6–7).

---

### Pitfall 9: In-Page Quizzes That Test Recall Instead of Understanding

**What goes wrong:** Static quiz implementations (radio buttons, reveal-answer patterns) default to factual recall: "What does `getByRole` return?" rather than applied reasoning: "Given this HTML, which locator is most appropriate and why?" Recall quizzes pass without comprehension and do not predict exercise performance.

**Prevention:**
- Each quiz question should present a scenario (a code snippet, a broken test, a HTML fragment) and ask learners to reason about it.
- Include at least one "what is wrong with this code?" question per session where the wrong code is a real common mistake from the pitfalls above.
- Include at least one question that requires the learner to predict what happens at runtime (tests the async mental model in particular).

**Phase mapping:** Quiz design for every session. The quiz review checklist should include: "Does this question require reasoning, or just recall?"

---

### Pitfall 10: Two-Hour Sessions Scoped to Cover Too Much

**What goes wrong:** A two-hour session is approximately 45–60 minutes of instruction and 60–75 minutes of guided and independent exercise. Course designers over-estimate what 60 minutes of exercise time covers for engineers who are simultaneously learning a language, a runtime model, an API, and a framework. Sessions become drive-by overviews with no time to encounter errors and debug them.

**Warning signs:**
- Session content outline has more than 3 new concepts
- Exercise has more than one independent "deliverable"
- Setup steps for the exercise take more than 10 minutes

**Prevention:**
- Each session should introduce at most 2–3 new concepts. Everything else is reinforcement of prior sessions.
- The exercise should be completable in 45 minutes by a learner who paid attention during instruction. Test this against someone unfamiliar with the material.
- Reserve 15 minutes at the end for debug time and questions — build this into the session plan, not as overflow.
- If a concept does not fit in a session without cutting exercise time, move it to the next session. Incomplete understanding compounds.

**Phase mapping:** Session design for all sessions, especially Sessions 3–6 where new API surface area is largest.

---

## Minor Pitfalls

---

### Pitfall 11: Shared Mutable Test State Between Tests

**What goes wrong:** Engineers with a C#+NUnit background are accustomed to `[TestFixture]` class-level state where `beforeAll` setup is reused across tests. They carry this pattern into Playwright and share page state (cookies, local storage, navigation position) between tests. Tests pass in sequence but fail when run in isolation or parallel.

**Prevention:**
- Teach test isolation explicitly in Session 4 (first full test-writing session).
- Demonstrate: run tests individually vs. as a suite — results should be identical.
- Show how Playwright's `test.beforeEach` provides a fresh page context per test.
- Frame it: "Unlike NUnit `[SetUp]`, Playwright's test isolation goes further — each test gets a fresh browser context by default."

**Phase mapping:** Session 4 (test structure and lifecycle).

---

### Pitfall 12: Static Site Font/Style Inconsistency Across Sessions

**What goes wrong:** Course HTML/CSS is authored session by session. Without a shared CSS file and component pattern from the start, each session page drifts — different heading sizes, inconsistent code block styling, different button colors for quiz elements. The visual inconsistency creates low-trust perception in learners.

**Prevention:**
- Author a shared `style.css` and a single session page template (HTML shell) before writing any content.
- Every session page uses the same template. No inline styles.
- Test the template in the GitHub Pages deployment before authoring content.

**Phase mapping:** Course site infrastructure phase (before Session 1 content is authored).

---

### Pitfall 13: Exercises Use Internal or Unstable Apps

**What goes wrong:** Exercises built around an internal demo app (company staging environment, locally-run app) become inaccessible when the app changes, goes offline, or requires VPN/login. Engineers cannot practice outside of work hours.

**Prevention:**
- Use only public, well-maintained practice applications: Playwright's own demo (`https://demo.playwright.dev/todomvc`), Sauce Labs SwagLabs demo, or similar.
- Verify at course authoring time that the chosen app is accessible without login, does not require a specific screen size, and is stable enough for automation.
- Lock exercises to specific app behaviors that are unlikely to change (e.g., the TodoMVC add/complete/delete flow is extremely stable).

**Phase mapping:** Before Session 1 exercise is authored. App selection is a prerequisite, not an afterthought.

---

### Pitfall 14: Forgetting `await` on `expect()` Assertions

**What goes wrong:** Playwright's web-first assertions (`expect(locator).toHaveText()`, `expect(locator).toBeVisible()`) are async and must be awaited. Engineers who correctly await action calls (`.click()`, `.fill()`) sometimes miss that assertions also need `await`. The test appears to pass because the assertion line does not throw — it just returns an unawaited Promise that is silently discarded.

**Prevention:**
- When teaching assertions in Session 4, explicitly demonstrate: non-awaited `expect()` does not fail the test — it silently passes. Show this live.
- The ESLint `no-floating-promises` rule catches this automatically — reinforce why it is in the starter repo.
- Include a "find the bug" exercise where the provided code has a missing `await` on an assertion.

**Phase mapping:** Session 4 (assertions introduction). Revisit in Session 5 quiz.

---

## Phase-Specific Warnings

| Session Topic | Likely Pitfall | Mitigation |
|---------------|----------------|------------|
| Session 1: TypeScript foundations | Type erasure confusion (Pitfall 3) | Explicit slide showing compiled output; types-are-compile-time-only framing |
| Session 1: TypeScript foundations | Cognitive overload from language + concepts simultaneously (Pitfall 10) | Limit to: variables, functions, types, classes. No async yet. |
| Session 2–3: Async/await | "await as boilerplate" rule without mental model (Pitfall 2) | Promise mental model before any Playwright code |
| Session 3: Locators | CSS/XPath taught first then undone (Pitfall 6) | Start with getByRole/getByLabel; CSS only as fallback |
| Session 3–4: First tests | Missing await on actions and assertions (Pitfalls 2, 14) | ESLint rule in starter repo; live demonstration of missing await |
| Session 3–4: First tests | Hard-coded wait anti-patterns (Pitfall 4) | Auto-waiting demo before any exercise involving dynamic elements |
| Session 4: Test structure | Shared state from NUnit mental model (Pitfall 11) | Explicit isolation demo; beforeEach vs. beforeAll discussion |
| Session 5–6: POM introduction | POM introduced before flat tests mastered (Pitfall 1) | POM only after 2+ sessions of flat test writing |
| Session 6–7: Fixtures | Reqnroll binding vs. Playwright fixture confusion (Pitfall 8) | Explicit "unlike Reqnroll" framing per concept |
| All sessions | Session content overloaded (Pitfall 10) | Max 3 new concepts per session; exercise timing test |
| All sessions | Quiz tests recall only (Pitfall 9) | Scenario-based questions; "what is wrong" code snippets |
| Site build: Infrastructure | GitHub Pages base URL 404s (Pitfall 5) | Deploy skeleton site before authoring content; relative paths only |
| Site build: Infrastructure | Visual inconsistency across session pages (Pitfall 12) | CSS + HTML template before any content |
| Exercise design: All | Exercises use unstable or inaccessible apps (Pitfall 13) | Public app selection locked before Session 1 |

---

## Sources

- TypeScript official docs — C#/Java programmer guide: https://www.typescriptlang.org/docs/handbook/typescript-in-5-minutes-oop.html
- Type erasure in TypeScript (FreeCodeCamp): https://www.freecodecamp.org/news/what-is-type-erasure-in-typescript/
- Playwright common mistakes (TestDino): https://testdino.com/blog/playwright-mistakes/
- Stop writing flaky tests — Playwright mistakes (Anna Tomka, Medium): https://medium.com/@anna_tomka/stop-writing-flaky-tests-how-to-avoid-common-playwright-mistakes-425da48b82d4
- Async guide for Playwright (DEV Community): https://dev.to/idavidov13/stop-writing-flaky-tests-your-foundational-guide-to-async-in-playwright-oi
- Catch missing await with ESLint in Playwright (Playwright official blog): https://dev.to/playwright/catch-missing-await-calls-in-playwright-tests-with-eslint-5fid
- Playwright auto-waiting (official docs): https://playwright.dev/docs/actionability
- Playwright locators best practices (Bondar Academy): https://bondaracademy.com/blog/playwright-locators-best-practices
- Playwright anti-patterns (Medium): https://medium.com/@gunashekarr11/anti-patterns-in-playwright-people-dont-realize-they-re-doing-00f84cd7dff0
- Manual to automation transition struggles: https://yrkan.com/blog/manual-to-automation-transition/
- GitHub Pages relative path fix (Maxim Orlov): https://maximorlov.com/deploying-to-github-pages-dont-forget-to-fix-your-links/
- GitHub Pages base path for project sites: https://devactivity.com/posts/apps-tools/mastering-github-pages-configure-base-paths-for-seamless-project-deployments/
- Avoiding async/await pitfalls in C# (NDC Copenhagen 2026, relevant to shared mental model): https://ndccopenhagen.com/agenda/avoiding-common-pitfalls-with-asyncawait-0jj8/03iwe8aune0
- Async mindset mental model (Medium): https://medium.com/@gthea/the-async-mindset-ecc3bf806422
