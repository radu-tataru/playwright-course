# Architecture Patterns: Static Course Website

**Domain:** Static educational course website (no backend, no build step)
**Researched:** 2026-04-07
**Confidence:** HIGH — patterns drawn from well-established static site conventions and GitHub Pages constraints

---

## Recommended Architecture

This is a **flat-file, multi-page static site**. No SPA, no routing framework, no build step. The browser's native navigation handles page transitions. Each session page is a standalone HTML file. JavaScript is scoped to the page it lives on.

```
                    ┌──────────────────────────────────┐
                    │          GitHub Pages             │
                    │     (serves from /docs or root)   │
                    └─────────────┬────────────────────┘
                                  │ HTTP
                    ┌─────────────▼────────────────────┐
                    │         Browser Client            │
                    │                                   │
                    │  ┌─────────┐   ┌───────────────┐ │
                    │  │  HTML   │   │  CSS (global) │ │
                    │  │  pages  │◄──│  + page vars  │ │
                    │  └────┬────┘   └───────────────┘ │
                    │       │                           │
                    │  ┌────▼────────────────────────┐ │
                    │  │   Vanilla JS modules        │ │
                    │  │  quiz.js | nav.js | utils.js│ │
                    │  └────┬───────────┬────────────┘ │
                    │       │           │               │
                    │  ┌────▼───┐  ┌───▼──────────┐   │
                    │  │ Quiz   │  │ Nav highlight │   │
                    │  │ state  │  │ (sessionStorage│  │
                    │  │ (DOM)  │  │ or URL hash)  │   │
                    │  └────────┘  └───────────────┘   │
                    └──────────────────────────────────┘
                                  │ outbound links
                    ┌─────────────▼────────────────────┐
                    │    External Exercise Repos        │
                    │  github.com/org/playwright-ex-01  │
                    │  github.com/org/playwright-ex-02  │
                    └──────────────────────────────────┘
```

---

## File / Directory Structure

```
playwright-course/              ← repo root (GitHub Pages serves from here)
│
├── index.html                  ← landing page: course overview, session list
├── syllabus.html               ← printable/shareable full curriculum
│
├── sessions/                   ← one file per session
│   ├── 01-intro-playwright.html
│   ├── 02-first-test.html
│   ├── 03-typescript-basics.html
│   ├── 04-locators.html
│   ├── 05-assertions.html
│   ├── 06-page-objects.html
│   ├── 07-fixtures.html
│   ├── 08-test-data.html
│   ├── 09-api-testing.html
│   ├── 10-debugging.html
│   ├── 11-reporting.html
│   └── 12-pom-capstone.html
│
├── css/
│   ├── reset.css               ← normalize browser defaults
│   ├── tokens.css              ← CSS custom properties (colors, spacing, type)
│   ├── layout.css              ← page skeleton, sidebar, main content grid
│   ├── components.css          ← quiz cards, code blocks, nav, breadcrumb
│   └── syntax.css              ← code highlighting styles
│
├── js/
│   ├── quiz.js                 ← quiz engine (question render, answer check, score)
│   ├── nav.js                  ← sidebar active-state, session prev/next
│   └── utils.js                ← shared helpers (DOM query wrappers, etc.)
│
├── assets/
│   ├── images/                 ← diagrams, screenshots
│   └── icons/                  ← UI icons (SVG preferred, inline or spritesheet)
│
├── data/
│   └── quiz/
│       ├── 01-quiz.json        ← quiz questions for session 01
│       ├── 02-quiz.json
│       └── ...                 ← one JSON file per session
│
└── .github/
    └── workflows/
        └── pages.yml           ← optional: gh-pages deploy action if needed
```

**Rationale for this layout:**
- `sessions/` isolates all session content — adding session 13 is one new file
- `data/quiz/` separates quiz content from quiz engine — questions can be edited without touching JS
- `css/` split by concern allows targeted edits without touching unrelated rules
- No `_` prefixes, no `src/`, no `dist/` — GitHub Pages serves files as-is

---

## Component Boundaries

Each component is defined by what it owns and what it does not touch.

### Component 1: Session Page (HTML)

**Owns:** Semantic content markup, quiz mount point (`<div id="quiz">` placeholder), exercise link block.

**Does not own:** Navigation state, quiz logic, styles.

**Communicates with:**
- `quiz.js` — via `data-quiz-src` attribute on the quiz mount div; JS reads this attribute to know which JSON file to fetch
- `nav.js` — via current URL; JS reads `window.location.pathname` to set active nav item
- Global CSS — via class names only (no inline styles in session HTML)

```html
<!-- Session page quiz mount point -->
<div id="quiz"
     data-quiz-src="../data/quiz/01-quiz.json"
     data-session="01">
</div>

<!-- Session exercise link block -->
<section class="exercise-links">
  <a href="https://github.com/org/playwright-ex-01" 
     target="_blank" rel="noopener">
    Exercise repo: Session 01
  </a>
</section>
```

### Component 2: Quiz Engine (`js/quiz.js`)

**Owns:** Fetching quiz JSON, rendering question UI into `#quiz`, tracking user selections, evaluating answers, displaying per-question feedback and final score.

**Does not own:** Quiz question data (lives in `data/quiz/*.json`), page layout, navigation.

**Communicates with:**
- `data/quiz/*.json` — inbound via `fetch()` triggered by reading `data-quiz-src`
- `#quiz` DOM node — outbound writes only (renders HTML, never reads back to other components)
- No `localStorage` for score persistence — scores reset on reload (scope: in-session knowledge check, not gradebook)

**Data flow:**

```
Page load
  → quiz.js reads data-quiz-src attribute from #quiz div
  → fetch('../data/quiz/01-quiz.json')
  → parse JSON array of question objects
  → render question cards into #quiz
  → user clicks answer
  → JS marks correct/incorrect on clicked element (CSS class toggle)
  → after all questions answered, render score summary
```

**Quiz JSON contract:**

```json
[
  {
    "id": "q1",
    "question": "What does page.goto() do?",
    "answers": [
      { "text": "Navigates to a URL", "correct": true },
      { "text": "Clicks a link", "correct": false },
      { "text": "Waits for navigation", "correct": false },
      { "text": "Opens a new tab", "correct": false }
    ],
    "explanation": "page.goto() instructs the browser to navigate to the given URL and waits for the load event."
  }
]
```

**Why JSON-in-`data/` over inline HTML quiz markup:** Separates content from presentation. Quiz questions can be edited by a non-developer without touching JS or HTML. The fetch call costs nothing meaningful for a 10-question local (same-origin) file.

**Why not localStorage for scores:** This is a knowledge check, not a gradebook. Persistence adds complexity with no learner benefit at this scope. If score persistence becomes a requirement later, `sessionStorage` (tab-scoped) is the least-surprise addition before touching `localStorage`.

### Component 3: Navigation (`js/nav.js` + shared HTML partial pattern)

**Owns:** Sidebar session list active-state highlighting, previous/next session links at bottom of each session page.

**Does not own:** The navigation HTML structure itself — that is duplicated across pages (see note below).

**Communicates with:**
- `window.location.pathname` — reads to determine current session, adds `aria-current="page"` and `.active` class to matching nav item
- Session page footer — injects prev/next anchor links based on a session-order array defined at top of `nav.js`

**On HTML duplication (sidebar):** Without a build step, the sidebar navigation HTML must be copy-pasted into every session page. This is the primary maintenance cost of a no-build-step architecture. The mitigation is:
1. Keep the sidebar HTML minimal (list of links, no logic)
2. All active-state logic lives in `nav.js`, not in the HTML
3. When a session is added, update the sidebar in every file — document this explicitly as a known maintenance step

An alternative is a custom element (`<course-nav>`) backed by a small web component that fetches a `nav-fragment.html`. This eliminates duplication but adds a fetch round-trip and JS dependency for navigation rendering. **Recommended only if the session count grows beyond 12 or maintenance friction becomes real.** Start with copy-paste; refactor if needed.

### Component 4: Shared CSS (`css/`)

**Owns:** Visual presentation for all components.

**Does not own:** Logic, content, state.

**Layer structure (cascade layers, no preprocessor needed):**

```css
/* main entry point: each session page links ONLY to this via <link> */

@import url('reset.css')     layer(reset);
@import url('tokens.css')    layer(tokens);
@import url('layout.css')    layer(layout);
@import url('components.css') layer(components);
@import url('syntax.css')    layer(syntax);
```

**Note on `@import` performance:** CSS `@import` was historically discouraged because it blocked parallel loading. With HTTP/2 (which GitHub Pages supports via Fastly CDN), multiple files load in parallel. At course scale (5 small CSS files, <50KB total), this is a non-issue. If a single-file preference exists, concatenate manually.

### Component 5: Exercise Links

**Not a JS component.** Exercise links are plain anchor tags pointing to public GitHub repos.

**Pattern:**

```html
<section class="exercise-block">
  <h2>Session Exercise</h2>
  <p>Fork this repo and complete the tasks in <code>exercises/01/</code>:</p>
  <a class="btn-exercise"
     href="https://github.com/org/playwright-exercises"
     target="_blank"
     rel="noopener noreferrer">
    Open Exercise Repo on GitHub
  </a>
</section>
```

**Decision: One exercise repo vs. per-session repos.** Use one exercise repo with session-numbered subdirectories (`exercises/01/`, `exercises/02/`). Learners fork once and work through sessions in the same fork. Per-session repos create 12 separate forks and increase cognitive overhead.

---

## Data Flow Summary

```
GitHub Pages CDN
  └─ serves static files (no server logic)
       │
       ├─ Browser requests index.html
       │    └─ links to css/reset.css ... css/syntax.css (parallel, HTTP/2)
       │    └─ links to js/nav.js (deferred)
       │
       ├─ User navigates to sessions/02-first-test.html
       │    ├─ nav.js reads pathname → adds .active to session 02 nav item
       │    ├─ quiz.js reads data-quiz-src attr → fetch('../../data/quiz/02-quiz.json')
       │    │    └─ renders quiz cards into #quiz div
       │    └─ Exercise link → external anchor (no JS, new tab)
       │
       └─ User submits quiz
            └─ quiz.js evaluates answers → toggles .correct/.incorrect CSS classes
            └─ score summary rendered into #quiz → no server call, no persistence
```

---

## GitHub Pages Constraints and Mitigations

**Constraint: Subpath routing.** Project sites are served at `https://username.github.io/repo-name/`, not at root. Absolute paths (`/css/main.css`) break.

**Mitigation: Use root-relative paths with `<base>` tag or use document-relative paths throughout.**

Recommended approach — root-relative with `<base>` tag in every HTML file:

```html
<head>
  <!-- Set once; all paths resolve from repo root -->
  <base href="/playwright-course/">
  <link rel="stylesheet" href="css/reset.css">
  ...
</head>
```

This is cleaner than document-relative paths (`../../css/reset.css`) which break if directory depth changes. The `<base>` tag value must match the repo name exactly.

**Constraint: No server-side includes.** Navigation HTML must be duplicated. Addressed in Component 3 above.

**Constraint: No 404 redirect tricks.** GitHub Pages has a `404.html` file that gets served for unknown paths, but there is no URL rewriting. All links must point to real files. Use `.html` extensions explicitly on all links — do not rely on extensionless URL resolution.

---

## Suggested Build Order (Phase Dependencies)

Components have real dependencies. Building in wrong order creates rework.

```
Phase 1: Shell before content
  ├─ tokens.css + reset.css   (no deps; everything else depends on these)
  ├─ index.html               (landing page, proves GitHub Pages deploy works)
  └─ layout.css               (needed before any session page looks right)

Phase 2: First session page (end-to-end vertical slice)
  ├─ sessions/01-intro.html   (real content, real structure)
  ├─ components.css           (styled content blocks, code snippets)
  ├─ nav.js                   (sidebar active-state)
  └─ data/quiz/01-quiz.json + quiz.js  (proves quiz pipeline works)

Phase 3: Remaining session pages
  ├─ Sessions 02–12           (content only; infra already proven)
  ├─ data/quiz/02–12-quiz.json
  └─ syllabus.html

Phase 4: Polish
  ├─ syntax.css               (code block syntax highlighting)
  ├─ Exercise link styling    (btn-exercise, visual treatment)
  └─ Responsive/mobile pass
```

**Rationale for this order:**
- `tokens.css` first because colors and spacing are referenced everywhere — changing tokens after components exist forces cascading visual fixes
- One full session page before the rest prevents discovering structural problems after 12 pages exist
- Quiz engine built once and proven in session 01 — all subsequent sessions use identical pattern
- Syntax highlighting deferred because it is cosmetic, not functional; it can be added without touching any other component

---

## Anti-Patterns to Avoid

### Anti-Pattern 1: Inline styles in session HTML
**Why bad:** Coupling visual decisions to content. Any visual change requires editing 12 session files.
**Instead:** CSS class names in HTML, rules in `components.css`.

### Anti-Pattern 2: Embedding quiz questions directly in HTML
**Why bad:** Non-developer content editors must navigate HTML to change a question. Risk of breaking markup.
**Instead:** JSON data files in `data/quiz/`, rendered by `quiz.js`.

### Anti-Pattern 3: Absolute paths without `<base>` tag
**Why bad:** `/css/main.css` resolves to `https://username.github.io/css/main.css`, bypassing the repo subpath. Every asset 404s.
**Instead:** `<base href="/repo-name/">` in `<head>`, then `href="css/main.css"`.

### Anti-Pattern 4: One monolithic JS file
**Why bad:** All quiz state, nav logic, and utilities in one file. Debugging session-specific quiz issues requires reading unrelated code.
**Instead:** `quiz.js`, `nav.js`, `utils.js` — each scoped to its component boundary.

### Anti-Pattern 5: Linking external exercise repos per-session
**Why bad:** Learners fork 12 repos; 12 sets of notifications; instructor manages 12 codebases.
**Instead:** One exercise repo with `exercises/01/` ... `exercises/12/` subdirectories.

---

## Scalability Considerations

| Concern | At 12 sessions (current) | If content grows significantly |
|---------|--------------------------|-------------------------------|
| Nav HTML duplication | Acceptable; 12 files | Introduce `<course-nav>` web component |
| Quiz JSON maintenance | Easy; 12 small files | No change needed |
| CSS growth | Manageable with 5 files | Add `@layer` specificity management |
| GitHub Pages bandwidth | Free tier, well within limits | No concern for a course site |
| Broken link drift | Minimal; exercise repo is one URL | Periodic link check (manual or CI) |

---

## Sources

- [Going Buildless — Max Böck](https://mxb.dev/blog/buildless/) — buildless CSS/JS architecture patterns
- [GitHub Pages Relative Paths — codestudy.net](https://www.codestudy.net/blog/github-pages-and-relative-paths/) — base URL and asset path solutions
- [GitHub Blog: Relative links for GitHub Pages](https://github.blog/2016-12-05-relative-links-for-github-pages/) — official GitHub Pages link behavior
- [How I Built an Interactive Quiz System With Just JavaScript — Medium/Codrift](https://medium.com/codrift/how-i-built-an-interactive-quiz-system-with-just-javascript-ca4a10d5d284) — vanilla JS quiz implementation patterns
- [QuizLib — alpsquid](https://alpsquid.github.io/quizlib/) — minimal JS quiz library as reference point
- [Sidebar navigation for course pages — Proof Mango](https://proofmango.com/make-online-course-navigation-better/) — course UX navigation patterns
- [Files, directories and naming conventions — GitHub Gist/acidtone](https://gist.github.com/acidtone/d77059ec1851eff266339a3df70f6984) — static site file/directory conventions
