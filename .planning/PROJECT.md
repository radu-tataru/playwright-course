# Playwright Course for QA Engineers

## What This Is

A static HTML5/CSS3 course website (hosted on GitHub Pages) that teaches Playwright with TypeScript to manual QA engineers who have a C#+Reqnroll background. The course spans ~10–12 two-hour sessions and is structured so that after every 1–2 sessions, engineers can immediately apply what they've learned — building incrementally from "first test running" to a full Page Object Model (POM) framework.

## Core Value

Engineers leave each session able to write and run real tests — not just read documentation and wait until the end.

## Requirements

### Validated

- [x] Course website is a static HTML5/CSS3 site with no backend, deployable to GitHub Pages — *Validated in Phase 01: site-infrastructure*
- [x] Course repo hosted on GitHub with GitHub Pages delivery — *Validated in Phase 01: site-infrastructure (deploy workflow created; end-to-end pending repo)*
- [x] Course content bridges from C#+Reqnroll mental model to Playwright concepts — *Validated in Phase 03: foundation-content-sessions-0-1 (bridge callout CSS components and explicit C# analogues in Session 0 and Session 1)*
- [x] ~10–12 two-hour sessions (Sessions 0–1 complete) — *Partially validated in Phase 03: first two sessions authored with 2-hour constraint enforced via D-03, D-04*

### Active

- [ ] Course website is a static HTML5/CSS3 site with no backend, deployable to GitHub Pages
- [ ] ~10–12 two-hour sessions, each covering a self-contained learning unit
- [ ] Every 1–2 sessions delivers a usable skill (runnable tests, working framework piece)
- [ ] TypeScript used throughout all Playwright exercises (familiar typing for C# engineers)
- [ ] Exercises use a public practice app (e.g., Sauce Labs demo, TodoMVC) — no internal dependencies
- [ ] In-page quizzes embedded in course pages for knowledge checks
- [ ] Session projects submitted after each 1–2 sessions for deeper assessment
- [ ] Final outcome: engineers can build a full POM framework (page objects, fixtures, test data)
- [ ] Course content bridges from C#+Reqnroll mental model to Playwright concepts
- [ ] Course repo hosted on GitHub with GitHub Pages delivery

### Out of Scope

- Backend / server-side components — static only, no authentication, no database
- JavaScript-only exercises — TypeScript throughout for consistency and C# familiarity
- CI/CD pipeline setup — advanced topic deferred beyond course scope
- Building or maintaining the practice application — use existing public demo app
- Automated grading of session projects — manual review only

## Context

**Audience:** Manual QA engineers who used C#+Reqnroll (Gherkin/BDD framework) but didn't build the framework themselves. They understand OOP concepts (classes, methods, inheritance) but have no JavaScript or TypeScript experience.

**Key mental model bridge:** Reqnroll step definitions ≈ Playwright test functions. Gherkin scenarios ≈ test descriptions. C# classes ≈ TypeScript classes. This bridge should be made explicit throughout the course.

**Delivery format:** Static site on GitHub Pages. Course content lives in HTML/CSS. Code exercises live in the same repo (or a linked exercise repo). No backend, no login, no CMS.

**Incremental value principle:** Unlike "read the docs end-to-end" courses, each session milestone must leave the engineer with a working artifact they can run and share.

## Constraints

- **Tech Stack**: HTML5 + CSS3 only — no backend frameworks, no build step for the course site itself
- **Hosting**: GitHub Pages — must work as a static site (relative links, no server-side routing)
- **Audience knowledge**: Engineers know C#+Reqnroll and basic OOP — course must not assume JS/TS knowledge
- **Session length**: 2 hours each — content must be scoped to fit (theory + exercise within session)
- **Assessment**: In-page quizzes (static, client-side JS acceptable) + session project assignments

## Key Decisions

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| TypeScript over JavaScript | Engineers have C# background — static typing reduces confusion, closer mental model | — Pending |
| Public practice app (not internal) | Internal apps change, require access — public demo app is stable and accessible | — Pending |
| Static site (no backend) | Simplicity, GitHub Pages compatibility, no maintenance overhead | — Pending |
| Session projects over final exam only | Incremental accountability, reinforces "useful after each session" principle | — Pending |

## Evolution

This document evolves at phase transitions and milestone boundaries.

**After each phase transition** (via `/gsd:transition`):
1. Requirements invalidated? → Move to Out of Scope with reason
2. Requirements validated? → Move to Validated with phase reference
3. New requirements emerged? → Add to Active
4. Decisions to log? → Add to Key Decisions
5. "What This Is" still accurate? → Update if drifted

**After each milestone** (via `/gsd:complete-milestone`):
1. Full review of all sections
2. Core Value check — still the right priority?
3. Audit Out of Scope — reasons still valid?
4. Update Context with current state

---
*Last updated: 2026-04-07 after Phase 03 (foundation-content-sessions-0-1) completion — Sessions 0 and 1 authored*
