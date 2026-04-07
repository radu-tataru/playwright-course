# Phase 2: Exercise Infrastructure — Context

**Gathered:** 2026-04-07
**Status:** Ready for planning

<domain>
## Phase Boundary

Create a Codespaces-ready exercise repository (separate from the course site repo) that a learner can open and run `npx playwright test` successfully within five minutes, with ESLint enforcing `@typescript-eslint/no-floating-promises` from Session 0 onward.

Requirements in scope: EXER-01, EXER-02, EXER-03, EXER-04

</domain>

<decisions>
## Implementation Decisions

### Repo Structure
- **D-01: Separate GitHub repo** — The exercise repo is a standalone public GitHub repository, independent of the course site repo. The Codespace link in Session 0 points to the exercise repo, not the course site repo. Learners fork/open only the exercise repo to do their work.
  - *Rationale: keeps the Codespace workspace clean (no course HTML/CSS), matches the pattern learners will see in professional Playwright projects, and simplifies the devcontainer scope.*

### Branch Strategy
- **D-02: Progressive starter branches** — Each `session-NN-starter` branch inherits the previous session's completed work. For example, `session-02-starter` contains the finished tests from Session 1 as its baseline. Learners only add new code for the current session.
  - *Explicitly chosen over isolated (each starter clean) and hybrid (starter = scaffold + relevant prior code). Rationale: mirrors how a real project evolves; learners always have working code to build on.*
- **D-03: Branch naming** — `session-NN-starter` and `session-NN-complete` for sessions 00–06 (14 branches total, plus `main`).

### Session 0 Starter Content
- **D-04: Bare scaffold** — Session 0 starter contains only the wiring: `package.json`, `playwright.config.ts`, and empty `/tests`, `/pages`, `/data` directories (with `.gitkeep` files). No example test file. Learners write their first file from scratch in Session 0.
  - *Rationale: the Session 0 exercise IS writing a first test — starting with a pre-written file removes the learning moment.*

### Playwright Config Defaults
- **D-05: Chromium only, workers=1** — `playwright.config.ts` defines a single project targeting Chromium. `workers: 1` is set explicitly to prevent test isolation confusion before learners understand parallelism.
  - *Rationale: keeps the config readable and output predictable for beginners; cross-browser can be introduced later.*
- **D-06: Base URL** — `baseURL: 'https://www.saucedemo.com'` pre-configured in `playwright.config.ts`. All exercises use Swag Labs as the single practice app.

### ESLint
- **D-07: ESLint flat config** — Use `eslint.config.mjs` (ESLint v9 flat config format). The Playwright Docker image ships Node 20+, which supports ES modules natively.
- **D-08: `no-floating-promises` active from Session 0** — `@typescript-eslint/no-floating-promises` is the primary rule for the course. This must be active in the starter repo before any learner writes test code.

### Claude's Discretion
- Exact `devcontainer.json` VS Code extension IDs and settings beyond Playwright and ESLint
- `tsconfig.json` strictness settings (strict mode vs relaxed for beginners)
- Whether to include a `.nvmrc` or rely solely on the Docker image's Node version
- ESLint rule set beyond `no-floating-promises` (keep minimal to avoid noise)

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Project Requirements
- `.planning/REQUIREMENTS.md` — EXER-01 through EXER-04 define all acceptance criteria for this phase
- `.planning/PROJECT.md` — Constraints: TypeScript throughout, Swag Labs as practice app, no internal dependencies

### Research Findings
- `.planning/research/STACK.md` — Playwright Docker image reference (`mcr.microsoft.com/playwright:latest`), VS Code extension IDs
- `.planning/research/ARCHITECTURE.md` — Exercise delivery architecture, devcontainer pattern, Codespaces guidance

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `css/`, `index.html`, `sessions/session-template.html` — course site files (Phase 1). The exercise repo is separate and does NOT include these.
- `.github/workflows/deploy.yml` — course site deploy workflow. Exercise repo will need its own GitHub setup but no deploy workflow (not a static site).

### Established Patterns
- TypeScript throughout — no JS files in exercises (matches course site JS which uses var/function for compatibility, but exercise code uses TypeScript)
- Swag Labs (`saucedemo.com`) is the single practice app for all sessions

### Integration Points
- The exercise repo's Codespace link will be embedded in `sessions/session-00.html` (Phase 3). The URL format will be: `https://github.com/codespaces/new?repo=<owner>/<exercise-repo>` or the simpler "Open in GitHub Codespaces" badge.
- Per-session starter branches are referenced from session HTML pages (Session N links to `session-NN-starter` branch).

</code_context>

<specifics>
## Specific Ideas

- The devcontainer must use `mcr.microsoft.com/playwright:latest` (per EXER-01) — this image pre-installs Node, browsers, and system dependencies, eliminating corporate machine compatibility issues.
- `npx playwright test` must exit cleanly with zero test files (per EXER-02 success criterion) — Playwright's `--pass-with-no-tests` flag or equivalent config handles this.
- The `session-00-complete` branch should contain the first real Playwright test (a login test against Swag Labs) — this is what learners are building toward in Session 0.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>

---

*Phase: 02-exercise-infrastructure*
*Context gathered: 2026-04-07*
