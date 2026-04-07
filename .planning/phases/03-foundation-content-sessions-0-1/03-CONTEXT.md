# Phase 3: Foundation Content (Sessions 0–1) — Context

**Gathered:** 2026-04-07
**Status:** Ready for planning

<domain>
## Phase Boundary

Author two session HTML pages — `sessions/session-00.html` (Environment Setup) and `sessions/session-01.html` (TypeScript Primer) — using `sessions/session-template.html` as the structural base. Both pages must include "Why this matters" boxes and C#+Reqnroll → Playwright bridge callouts.

Requirements in scope: CONT-01, CONT-02, LEARN-01, LEARN-03

</domain>

<decisions>
## Implementation Decisions

### C# Bridge Callout Style (LEARN-03)
- **D-01: A+B hybrid** — Two callout formats, both using the same CSS class so they're visually related:
  - **Side-by-side code block** — when syntax is being compared (e.g. step definition vs test(), C# types vs TypeScript types, async Task vs async/await). Left panel: C#/Reqnroll. Right panel: TypeScript/Playwright.
  - **Text callout box** — when bridging concepts where code isn't the point (e.g. "Codespace = your dev environment", "Resilient locators = the same instinct as good step definitions"). Prose only, no code.
  - Use a `.bridge` CSS class (or similar) on both variants so they share visual identity (border-left accent, background tint, "C# → Playwright" label).
  - *Explicitly chosen over: side-by-side only (too verbose for concept bridges), text-only (loses syntax comparison power), inline prose (too easy to skip).*

### "Why This Matters" Box (LEARN-01)
- **D-02: Skill preview + pain-point combo** — Each session opens with a box containing two elements:
  - "By the end of this session you can…" (1–3 bullet points, concrete skills)
  - "Without this, you'd…" (1 sentence describing the problem this session solves)
  - Appears before ANY instructional content — first thing on the page after the `<h1>`.
  - Use an existing callout variant from `css/components.css` (the planner should check which variant fits — info/tip/warning).

### TypeScript Primer Scope (Session 1)
- **D-03: Read and understand confidently, not write from memory** — Session 1 ends with learners who can read any TypeScript snippet in the course without confusion. Writing from memory is NOT the goal. Scope:
  - Types + type inference (string, number, boolean, arrays, union types)
  - Interfaces and type aliases (C# class analogy)
  - async/await mental model (C# Task analogy — same keyword, same idea)
  - Type erasure demo: show a typed `.ts` file and its compiled `.js` output side by side — proves types don't exist at runtime
  - **Out of scope for Session 1:** generics, decorators, enums, advanced utility types — these appear only if/when Playwright needs them
- **D-04: 2-hour constraint** — Theory + reading exercises only. No writing exercise in Session 1 (that starts in Session 2). The session ends with a reading comprehension check, not a coding task.

### Session 0 Setup Path
- **D-05: Codespaces-only** — Session 0 links to the exercise repo Codespace. No local setup instructions for now.
  - Include a brief note: "If your organisation blocks Codespaces, contact your instructor — a local setup guide is available separately."
  - Session 0 exercise: fork the repo → open Codespace on `session-00-starter` → run `npx playwright test` → confirm "0 passed" or "No tests found" exit.

### Claude's Discretion
- Exact prose wording for session introductions, learning objectives, and body text
- Number and specific content of C# bridge callouts per session (minimum 1 per session per LEARN-03)
- Whether to use `<details>`/`<summary>` for optional "deeper dive" sections
- Exact CSS class name for bridge callout (`.bridge`, `.cs-bridge`, `.concept-bridge`, etc.)
- Internal section structure within each session (headers, sub-sections)

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Existing Site Structure
- `sessions/session-template.html` — structural base for both new pages (sidebar, head, script loading pattern)
- `css/components.css` — contains pre-built callout variants, quiz styles, exercise block styles — check before inventing new classes
- `index.html` — sidebar nav HTML to copy verbatim (per Phase 1 decision: sidebar is duplicated)

### Project Requirements
- `.planning/REQUIREMENTS.md` — CONT-01, CONT-02, LEARN-01, LEARN-03 define all acceptance criteria
- `.planning/PROJECT.md` — Audience section: C#+Reqnroll engineers, no JS/TS experience; Core Value; Key mental model bridge

### Phase Context
- `.planning/phases/01-site-infrastructure/01-CONTEXT.md` — page layout decisions, CSS conventions
- `.planning/phases/02-exercise-infrastructure/02-CONTEXT.md` — exercise repo structure (session branches, Codespace URL pattern)

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `sessions/session-template.html` — copy this for both session pages; update title, base href comment, content only
- `css/components.css` — callout/exercise/quiz classes already exist; read before adding new CSS
- `js/nav.js` — active sidebar highlighting is automatic; no changes needed
- `js/utils.js` — copy button on all `<pre>` blocks is automatic; no changes needed

### Established Patterns
- Sidebar HTML is duplicated verbatim on every page (not injected by JS)
- Scripts loaded at end of body: Highlight.js first, then `hljs.highlightAll()`, then `nav.js defer`, then `utils.js defer`
- `<base href="/">` for local dev; comment marks where to update for GitHub Pages

### Integration Points
- Session 0 must link to the exercise repo Codespace (URL format from Phase 2: the separate `playwright-course-exercises` repo)
- Session 0 Codespace link targets `session-00-starter` branch specifically
- Both pages must be linked from `index.html` sidebar (already present as `session-00.html` and `session-01.html`)

</code_context>

<specifics>
## Specific Ideas

- Session 0 Codespace button: use a prominent `<a>` styled as a button linking to `https://github.com/codespaces/new?repo=OWNER/playwright-course-exercises&ref=session-00-starter` — the owner/repo needs updating when the exercise repo is pushed.
- The type erasure demo in Session 1 should show a REAL TypeScript snippet with interface + typed function, then the compiled JS output with types stripped — makes the "TypeScript is just JavaScript with annotations" point viscerally clear for C# engineers who expect compiled binaries.
- Session 1 C# bridge: `async Task<bool> Login()` → `async ({ page }): Promise<void>` — same async keyword, same awaitable concept, different syntax.

</specifics>

<deferred>
## Deferred Ideas

- Local setup instructions for corporate-restricted environments — out of scope for Phase 3; note in Session 0 with "contact instructor" text
- Reading comprehension quiz for Session 1 — LEARN requirements don't specify a quiz for Session 1; defer to Phase 4 quiz pattern if needed
- Video/animated type erasure demo — static site constraint, out of scope

</deferred>

---

*Phase: 03-foundation-content-sessions-0-1*
*Context gathered: 2026-04-07*
