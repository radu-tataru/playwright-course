---
phase: 01-site-infrastructure
plan: "02"
subsystem: ui
tags: [html, pico-css, highlight-js, vanilla-js, sidebar, nav, clipboard, github-pages]

# Dependency graph
requires:
  - phase: 01-site-infrastructure
    plan: "01"
    provides: "CSS layer stack (tokens, layout, components, syntax) and design token system"
provides:
  - "Landing page (index.html) with sidebar navigation linking all 7 course sessions"
  - "Session template (sessions/session-template.html) with TypeScript code blocks and syntax highlighting"
  - "Sidebar active-state highlighting via js/nav.js using aria-current"
  - "Copy-to-clipboard on all pre blocks via js/utils.js using navigator.clipboard API"
  - "Prev/next session navigation at bottom of session pages"
affects:
  - 01-03
  - 03-foundation-content
  - 04-core-test-content
  - 05-forms-pom-content

# Tech tracking
tech-stack:
  added:
    - "Pico CSS v2.1.1 (classless CDN) - zero-class semantic HTML styling with dark mode"
    - "Highlight.js 11.11.1 (CDN) - client-side TypeScript syntax highlighting"
    - "navigator.clipboard API (browser native) - copy-to-clipboard without third-party library"
  patterns:
    - "Sidebar duplicated verbatim across all pages (no server-side include or JS injection)"
    - "base href=/Playwright-course/ at head of every page — all asset paths resolve from repo root regardless of page depth"
    - "Scripts loaded at bottom of body with defer — avoids blocking HTML parse"
    - "Highlight.js loaded before nav.js/utils.js — hljs.highlightAll() runs synchronously, then deferred scripts activate"

key-files:
  created:
    - index.html
    - sessions/session-template.html
    - js/nav.js
    - js/utils.js
  modified: []

key-decisions:
  - "Sidebar HTML duplicated across pages (not injected by JS) — simpler, works without JS, consistent with static-site constraint"
  - "base href=/Playwright-course/ with HTML comment UPDATE notice — repo name placeholder, must be changed before first deploy"
  - "Both JS files use var/function (no let/const, no arrow functions) — maximum compatibility, no transpile step"
  - "hljs.highlightAll() called inline before deferred scripts — ensures syntax highlighting runs before copy button injection"

patterns-established:
  - "Page pattern: DOCTYPE + html[lang=en data-theme=dark] + head with base href + Pico + custom CSS + body with .site-layout > .sidebar + .main.content + scripts at bottom"
  - "Session page pattern: adds css/syntax.css and highlight.js CDN links; includes nav.js and utils.js; ends with .prev-next nav"
  - "JS pattern: DOMContentLoaded + querySelectorAll + forEach — no frameworks, no modules, no build step"

requirements-completed: [SITE-04, SITE-05, SITE-06, SITE-07]

# Metrics
duration: 5min
completed: "2026-04-07"
---

# Phase 01 Plan 02: HTML Pages and JavaScript Modules Summary

**Landing page, session template, sidebar active-state nav, and copy-to-clipboard — fully wired static skeleton using Pico CSS classless, Highlight.js, and vanilla JS with no build step.**

## Performance

- **Duration:** 5 min
- **Started:** 2026-04-07T18:07:17Z
- **Completed:** 2026-04-07T18:12:00Z
- **Tasks:** 2
- **Files created:** 4

## Accomplishments

- index.html landing page with Pico CSS classless dark theme, sidebar linking all 7 sessions, and course description list
- sessions/session-template.html with two real TypeScript code blocks (Playwright test + interface example), Highlight.js syntax highlighting, sidebar, and prev/next navigation
- js/nav.js reads window.location.pathname and marks matching sidebar link with aria-current="page" + class="active"
- js/utils.js injects Copy button into every pre block using navigator.clipboard API with Copied!/Error visual feedback

## Task Commits

Each task was committed atomically:

1. **Task 1: Create index.html and session-template.html** - `c930829` (feat)
2. **Task 2: Create nav.js and utils.js** - `5720f12` (feat)

## Files Created/Modified

- `index.html` - Landing page: Pico CSS + 4 custom CSS files, sidebar with 7 session links, course description list, nav.js script
- `sessions/session-template.html` - Session template: adds syntax.css + Highlight.js CDN, two TypeScript code blocks, sidebar, prev/next nav, nav.js + utils.js scripts
- `js/nav.js` - Sidebar active-state: DOMContentLoaded handler, querySelectorAll('.sidebar nav a'), pathname normalization, aria-current + active class on match
- `js/utils.js` - Copy-to-clipboard: DOMContentLoaded handler, querySelectorAll('pre'), button injection, navigator.clipboard.writeText with Copied!/Error feedback

## Decisions Made

- Sidebar HTML duplicated across pages rather than injected by JS — keeps pages functional without JavaScript, consistent with the static-site no-build constraint, and makes the HTML source easier for students to read
- Used `<base href="/Playwright-course/">` with an explicit HTML comment asking to update the repo name before first deploy — the actual GitHub repo name is unknown at authoring time
- JS files written with `var` and `function` declarations (no `let`/`const`, no arrow functions) — matches the plan's maximum-compatibility requirement, no transpiler needed
- hljs.highlightAll() called inline (not deferred) to ensure code blocks are highlighted before the copy button is injected by utils.js

## Deviations from Plan

None - plan executed exactly as written.

## Issues Encountered

None.

## User Setup Required

None — no external service configuration required for this plan.

**Before first GitHub Pages deploy:** Update `<base href>` in both HTML files to match the actual GitHub repository name. The comment `<!-- UPDATE: Change href to match your GitHub repo name -->` marks both locations.

## Next Phase Readiness

- All four files exist and are wired correctly — plan 01-03 can verify deployment by pushing to main and checking GitHub Pages
- Sidebar HTML pattern established — all future session pages must duplicate the sidebar nav block verbatim
- base href pattern established — all future pages must include the base tag with the same repo-root href
- No blockers for plan 01-03 (skeleton deploy verification)

## Self-Check: PASSED

- FOUND: index.html
- FOUND: sessions/session-template.html
- FOUND: js/nav.js
- FOUND: js/utils.js
- FOUND: .planning/phases/01-site-infrastructure/01-02-SUMMARY.md
- FOUND: commit c930829 (Task 1)
- FOUND: commit 5720f12 (Task 2)

---
*Phase: 01-site-infrastructure*
*Completed: 2026-04-07*
