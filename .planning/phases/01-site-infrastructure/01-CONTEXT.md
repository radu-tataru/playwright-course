# Phase 1: Site Infrastructure - Context

**Gathered:** 2026-04-07
**Status:** Ready for planning

<domain>
## Phase Boundary

Deploy a static HTML5/CSS3 GitHub Pages skeleton: global layout, shared CSS layers, navigation (sidebar + prev/next), Highlight.js syntax highlighting, copy-to-clipboard utility, and a template session page that proves all assets load correctly from the live subdirectory URL before any course content is authored.

Requirements in scope: SITE-01, SITE-02, SITE-03, SITE-04, SITE-05, SITE-06, SITE-07

</domain>

<decisions>
## Implementation Decisions

### Page Layout
- **D-01:** Sidebar + content two-column layout — fixed left sidebar always visible, main content on the right. Standard docs/course layout.
- **D-02:** Comfortable reading width for content area — cap at ~720-800px, centered with whitespace on wide screens. Optimizes reading of prose and code together.
- **D-03:** Compact sidebar — ~220-260px wide, session titles only. Navigation without competing with content.

### Claude's Discretion
- Visual theme (light/dark/both) and accent color beyond Pico CSS classless defaults
- Navigation structure in sidebar (flat numbered list vs grouped by learning band)
- Syntax highlighting theme (e.g., github-dark, monokai, atom-one)
- Code block styling details (filename labels, line numbers, etc.)
- Mobile layout behavior (how sidebar collapses on small screens)

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Project Requirements
- `.planning/REQUIREMENTS.md` — SITE-01 through SITE-07 define all acceptance criteria for this phase
- `.planning/PROJECT.md` — Constraints section: static HTML5/CSS3 only, no build step, GitHub Pages hosting

### Research Findings
- `.planning/research/STACK.md` — Exact stack decisions: Pico CSS v2.1.1 CDN URLs, Highlight.js 11.11.1 CDN, vanilla JS quiz/nav approach
- `.planning/research/ARCHITECTURE.md` — File/directory structure, `<base>` tag GitHub Pages fix, CSS layer approach, quiz JSON data pattern
- `.planning/research/PITFALLS.md` — Pitfall 5: GitHub Pages base URL 404s (deploy skeleton before any content); Pitfall 12: visual inconsistency

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- None — greenfield project. No existing components or patterns.

### Established Patterns
- None yet. This phase establishes the patterns that all subsequent phases follow.

### Integration Points
- This phase creates the HTML template and CSS/JS that all session content pages (Phases 3–5) will use. The skeleton must be production-ready before content is authored.

</code_context>

<specifics>
## Specific Ideas

- The `<base href="/repo-name/">` tag fix is critical — must be verified working on the live GitHub Pages URL before this phase is considered done (per SITE-02 success criterion).
- Copy-to-clipboard (SITE-07) should work on all `<pre>` blocks, not just code in specific locations.
- The template session page should contain a real TypeScript code block so Highlight.js can be visually verified.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>

---

*Phase: 01-site-infrastructure*
*Context gathered: 2026-04-07*
