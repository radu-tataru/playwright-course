# Stack Research: Playwright TypeScript Course Website

**Project:** Static HTML5/CSS3 course site on GitHub Pages  
**Researched:** 2026-04-07  
**Constraint driving all decisions:** No backend, no build step, no npm pipeline for the site itself — pure HTML/CSS/JS files served by GitHub Pages.

---

## Recommended Stack

| Tool | Version | Purpose | Confidence |
|------|---------|---------|------------|
| Plain HTML5 + CSS3 | Native | Site structure and layout | HIGH |
| Pico CSS (classless) | v2.1.1 | Base styling — semantic HTML only, no added classes | HIGH |
| CSS Custom Properties | Native | Theming (dark mode, brand colors, code accent) | HIGH |
| Highlight.js | 11.11.1 | Syntax highlighting for TypeScript/JS code blocks | HIGH |
| Vanilla JS (no framework) | ES2020 | Quiz logic, navigation toggles, progress state | HIGH |
| localStorage | Browser native | Persist quiz answers and session progress client-side | HIGH |
| GitHub Pages | N/A | Hosting — zero config for public repos | HIGH |
| GitHub Codespaces + devcontainer | mcr.microsoft.com/playwright (latest) | Exercise delivery environment for students | HIGH |
| `.devcontainer/devcontainer.json` | Dev Containers spec | Pre-configures Node, Playwright, browsers for students | HIGH |

---

## Rationale

### CSS Framework: Pico CSS v2.1.1 (classless mode)

Use Pico CSS in classless mode via CDN:

```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@picocss/pico@2/css/pico.classless.min.css">
```

**Why Pico CSS over Bootstrap / Tailwind / Bulma:**
- Zero build step required. Bootstrap v5 and Tailwind both add significant complexity (PostCSS, npm pipeline, purging) that violates the "plain HTML" constraint.
- Classless means you write semantic HTML5 (`<article>`, `<section>`, `<nav>`, `<code>`) and it looks good without adding `class="row col-md-8 px-4"` everywhere. This keeps the HTML source readable and educational — important because the HTML itself is visible to students.
- Pico v2 ships with built-in dark mode (via `prefers-color-scheme`) and ~10KB gzipped. No JavaScript required for styling.
- Bootstrap is appropriate when you have a design team and a build pipeline. Here you have neither.

**Why not Water.css (2KB, also classless):**
Water.css is good but has less active maintenance and fewer components. Pico v2.1.1 includes responsive typography, styled `<details>` for collapsible sections, and properly styled `<code>` and `<pre>` blocks — all needed for a course site.

**Why not a system font stack only / no CSS framework:**
Without a baseline framework, you spend significant time on typography rhythm, dark mode, mobile responsiveness, and form styling. Pico CSS buys all of that for free on a CDN link.

---

### Syntax Highlighter: Highlight.js 11.11.1

```html
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/highlight.js/11.11.1/styles/github-dark.min.css">
<script src="https://cdnjs.cloudflare.com/ajax/libs/highlight.js/11.11.1/highlight.min.js"></script>
<script>hljs.highlightAll();</script>
```

**Why Highlight.js over Prism.js:**
Prism.js is technically capable (v1.29.0 on cdnjs; v2 is in development and not yet stable as of early 2026). However, Highlight.js wins for this use case on three counts:

1. **Auto-detection by default.** Call `hljs.highlightAll()` and it works. Prism requires explicit `language-*` class attributes on every code block AND separate language component files loaded per-language. Managing this in plain HTML with no build step is error-prone.
2. **Actively maintained at 11.11.1.** Prism's v1 branch is in maintenance-only mode (security PRs only) while v2 is unstable.
3. **Zero-dependency CDN setup.** One CSS link + one script tag and it initialises itself.

**Why not Shiki:**
Shiki is the VS Code engine and produces the best output quality, but it is designed for build-time use (Node.js). Running it client-side in the browser is explicitly discouraged by its authors and is 7x slower than Prism. Not suitable for a zero-build static site.

**Theme recommendation:** `github-dark.min.css` — visually familiar to engineers using GitHub and VS Code, good TypeScript/JavaScript token contrast.

**TypeScript support:** Highlight.js includes TypeScript detection in its default bundle. No extra language file needed.

---

### Quiz Layer: Vanilla JavaScript + localStorage

**Do not use QuizLib.js.** Its last release is v1.0.1 from October 2017. The project has 21 commits and is effectively abandoned. It would introduce unmaintained third-party code for a problem solvable in ~60 lines of vanilla JS.

**The recommended pattern is a custom, inline quiz component:**

```html
<form class="quiz" data-quiz="session-2">
  <fieldset>
    <legend>Which Playwright locator matches by accessible role?</legend>
    <label><input type="radio" name="q1" value="a"> getByTestId()</label>
    <label><input type="radio" name="q1" value="b"> getByRole()</label>
    <label><input type="radio" name="q1" value="c"> locator('css')</label>
  </fieldset>
  <button type="submit">Check answer</button>
  <p class="quiz-result" hidden></p>
</form>
```

```javascript
// ~60 lines, no library needed
document.querySelectorAll('form.quiz').forEach(form => {
  form.addEventListener('submit', e => {
    e.preventDefault();
    const correct = form.dataset.correct;
    const selected = form.querySelector('input[type=radio]:checked')?.value;
    const result = form.querySelector('.quiz-result');
    result.hidden = false;
    result.textContent = selected === correct ? 'Correct.' : 'Incorrect — review the locator section.';
    result.className = 'quiz-result ' + (selected === correct ? 'pass' : 'fail');
    localStorage.setItem(form.dataset.quiz, selected === correct ? 'pass' : 'fail');
  });
});
```

**Why this approach:**
- Total control over markup, styling, and behaviour
- localStorage persists state across page loads without a backend
- No third-party dependency that can go stale
- Multiple choice and true/false work with the same pattern
- Easy to extend (multi-question flow, score totals) without being locked into a library's API

---

### Typography / Fonts

Use the system font stack via CSS variables — no external font loading:

```css
:root {
  --pico-font-family-sans-serif: ui-sans-serif, system-ui, -apple-system, BlinkMacSystemFont,
    "Segoe UI", Roboto, sans-serif;
  --pico-font-family-monospace: ui-monospace, SFMono-Regular, "SF Mono", Menlo,
    Consolas, "Liberation Mono", monospace;
}
```

**Why not Google Fonts CDN:**
- External font loading adds a render-blocking request
- GDPR concern for EU-based learners (Google Fonts logs IP addresses)
- System fonts load instantly and look correct on both Windows (Segoe UI) and macOS (SF Pro)
- Engineers viewing the site on corporate proxies often have Google Fonts blocked

---

### Exercise Delivery: GitHub Codespaces + devcontainer

This is the highest-leverage decision for student experience. The pattern:

1. The course repo contains a `.devcontainer/devcontainer.json` pointing to the official Playwright Docker image: `mcr.microsoft.com/playwright:latest`
2. Students click "Open in Codespace" (one link, zero local setup)
3. The container arrives with Node.js, all Playwright browsers, and the VS Code Playwright extension pre-installed
4. Session exercise starter files live in `exercises/session-N/` folders

**devcontainer.json minimum:**

```json
{
  "name": "Playwright Course",
  "image": "mcr.microsoft.com/playwright:latest",
  "postCreateCommand": "npm install",
  "customizations": {
    "vscode": {
      "extensions": [
        "ms-playwright.playwright",
        "dbaeumer.vscode-eslint"
      ]
    }
  }
}
```

**Why Codespaces over "download a zip":**
- The biggest barrier for C# engineers moving to TypeScript is Node.js version mismatches, npm errors, and browser install failures on corporate machines. Codespaces eliminates all of this.
- Playwright's official Docker image is maintained by Microsoft and pins correct Node + browser versions.
- Students can run headless tests in a Codespace without any display server configuration.
- GitHub provides 60 free hours/month per user on the free tier — sufficient for 10-12 two-hour sessions.

**Why not local-only with a setup guide:**
Local setup guides inevitably fail for a subset of students on corporate Windows machines with restricted permissions or proxy configurations. One failed setup burns a full session. Codespaces is the reliable path.

**Why not Gitpod or StackBlitz:**
GitHub Codespaces integrates directly with the course repo on GitHub. No separate account needed — students already have GitHub access to clone/fork the course repo. StackBlitz WebContainers do not support Playwright browser execution.

---

### GitHub Pages Configuration

No Jekyll, no static site generator. GitHub Pages can serve raw HTML/CSS/JS from the repository root or a `/docs` folder with zero configuration.

Use a flat file structure:
```
/index.html          (course overview)
/session-01/index.html
/session-02/index.html
...
/css/main.css        (overrides on top of Pico)
/js/quiz.js          (shared quiz logic)
/exercises/session-01/  (starter TypeScript files)
```

**Why no Jekyll / Hugo / Eleventy / Astro:**
The PROJECT.md constraint is explicit: "HTML5 + CSS3 only — no backend frameworks, no build step for the course site itself." These generators all require a build step. Jekyll runs server-side on GitHub Pages but adds a layer of abstraction (Liquid templates, `_config.yml`) that is unnecessary for 10-12 static pages and creates a maintenance surface. For a 12-page site built once and updated occasionally, the overhead is not justified.

---

## What NOT to Use

| Tool | Why Not |
|------|---------|
| Jekyll (GitHub Pages built-in SSG) | Adds Liquid template syntax and `_config.yml` complexity for a 12-page site. Violates "plain HTML" constraint. |
| Astro / Hugo / Eleventy | All require a build step. Correct tools for larger content sites, wrong here. |
| Bootstrap 5 | Requires class-heavy HTML markup (`row`, `col-*`, `btn btn-primary`). Overkill with build pipeline for a static course. |
| Tailwind CSS | Requires a PostCSS build step to purge unused utilities. Completely incompatible with the no-build constraint. |
| React / Vue / Svelte | Single-page app frameworks are wrong for a multi-page static course site. No router, no server, no need. |
| QuizLib.js (ALPSquid) | Last updated 2017. Abandoned library. A 60-line vanilla JS alternative is more reliable and maintainable. |
| Shiki | Server/build-time highlighter. Not suitable for client-side CDN use. |
| Google Fonts CDN | External dependency, GDPR issues, blocked by corporate proxies. System font stack is equivalent. |
| StackBlitz / WebContainers | Does not support Playwright browser binaries. Students cannot run tests. |
| LocalStorage for quiz scoring across sessions | Suitable for session-level progress. Do not attempt to build a persistent grade book with localStorage — it is not the right tool for that. Manual project review is the stated pattern. |

---

## Exercise Delivery Options

Three patterns exist in the ecosystem. Recommendation with rationale follows.

### Option A: GitHub Codespaces (RECOMMENDED)

**Pattern:** Course repo contains `.devcontainer/devcontainer.json`. Each session has a `exercises/session-N/` directory with a TypeScript starter file, a `playwright.config.ts`, and a `package.json`. Students fork or clone the repo, open in Codespace, and work in a pre-configured environment.

**Pros:** Zero local setup. All browsers included. Works on any OS. VS Code extension pre-installed. The Playwright-FYI organization has public reference templates for this exact pattern.

**Cons:** Requires GitHub account. Codespace startup time is 30-60 seconds. Free tier is 60 hours/month (sufficient for this course).

**Confidence:** HIGH — official Playwright Docker image is `mcr.microsoft.com/playwright`, maintained by Microsoft, used in the Playwright-FYI teaching org.

---

### Option B: Template Repository + Local Clone

**Pattern:** The exercise repo is a GitHub Template Repository. Students click "Use this template", clone locally, run `npm install && npx playwright install`. Each session directory contains starter tests.

**Pros:** Works offline after setup. No Codespaces quota concerns.

**Cons:** Local setup fails for a predictable subset of students on Windows corporate machines. Node version conflicts, npm proxy issues, browser binary download failures are all real. This pattern works best as a fallback for students who cannot use Codespaces.

**Confidence:** MEDIUM — standard pattern but with well-known friction points.

---

### Option C: CodePen / Stackblitz Embeds

**Pattern:** Embed interactive code examples in the HTML course pages using CodePen or StackBlitz iframes.

**Verdict:** NOT suitable for Playwright exercises. Playwright requires real browsers and Node.js. Neither CodePen nor StackBlitz WebContainers can execute Playwright browser automation. This option works only for trivial JavaScript demos (non-testing code).

**Confidence:** HIGH (that this will not work for Playwright).

---

### Recommended Delivery Architecture

```
course-repo/
├── index.html                    # Course overview (GitHub Pages root)
├── session-01/
│   └── index.html                # Session content
├── ...
├── css/
│   └── main.css                  # Overrides on Pico CSS
├── js/
│   └── quiz.js                   # Shared quiz component (~60 lines)
├── exercises/
│   ├── session-01/
│   │   ├── package.json
│   │   ├── playwright.config.ts
│   │   └── tests/
│   │       └── starter.spec.ts
│   └── ...
└── .devcontainer/
    └── devcontainer.json         # Codespaces config
```

The website and exercises live in the same repo. GitHub Pages serves from the root. Students open the Codespace for exercises and navigate to the Pages site for reading material.

---

## Sources

- Pico CSS official docs: https://picocss.com/ (v2.1.1 confirmed)
- Pico CSS classless CDN: https://picocss.com/docs/classless
- Highlight.js official: https://highlightjs.org/ (v11.11.1 confirmed)
- cdnjs Highlight.js: https://cdnjs.com/libraries/highlight.js/
- Prism.js official: https://prismjs.com/ (v1.x, v2 in development — LOW confidence on stability)
- QuizLib GitHub: https://github.com/ALPSquid/quizlib (last commit 2017 — abandoned)
- Playwright Docker image: https://playwright.dev/docs/docker
- Playwright-FYI Codespaces template: https://github.com/Playwright-FYI/playwright-learn-codespaces
- Playwright Codespaces guide: https://ultimateqa.com/playwright-tests-in-github-codespaces/
- Classless CSS comparison: https://dev.to/logrocket/comparing-classless-css-frameworks-3267
- Syntax highlighter comparison (2025): https://chsm.dev/blog/2025/01/08/shiki-code-highlighting
- GitHub Codespaces docs: https://docs.github.com/en/codespaces/setting-up-your-project-for-codespaces
