<!-- GSD:project-start source:PROJECT.md -->
## Project

**Playwright Course for QA Engineers**

A static HTML5/CSS3 course website (hosted on GitHub Pages) that teaches Playwright with TypeScript to manual QA engineers who have a C#+Reqnroll background. The course spans ~10–12 two-hour sessions and is structured so that after every 1–2 sessions, engineers can immediately apply what they've learned — building incrementally from "first test running" to a full Page Object Model (POM) framework.

**Core Value:** Engineers leave each session able to write and run real tests — not just read documentation and wait until the end.

### Constraints

- **Tech Stack**: HTML5 + CSS3 only — no backend frameworks, no build step for the course site itself
- **Hosting**: GitHub Pages — must work as a static site (relative links, no server-side routing)
- **Audience knowledge**: Engineers know C#+Reqnroll and basic OOP — course must not assume JS/TS knowledge
- **Session length**: 2 hours each — content must be scoped to fit (theory + exercise within session)
- **Assessment**: In-page quizzes (static, client-side JS acceptable) + session project assignments
<!-- GSD:project-end -->

<!-- GSD:stack-start source:research/STACK.md -->
## Technology Stack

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
## Rationale
### CSS Framework: Pico CSS v2.1.1 (classless mode)
- Zero build step required. Bootstrap v5 and Tailwind both add significant complexity (PostCSS, npm pipeline, purging) that violates the "plain HTML" constraint.
- Classless means you write semantic HTML5 (`<article>`, `<section>`, `<nav>`, `<code>`) and it looks good without adding `class="row col-md-8 px-4"` everywhere. This keeps the HTML source readable and educational — important because the HTML itself is visible to students.
- Pico v2 ships with built-in dark mode (via `prefers-color-scheme`) and ~10KB gzipped. No JavaScript required for styling.
- Bootstrap is appropriate when you have a design team and a build pipeline. Here you have neither.
### Syntax Highlighter: Highlight.js 11.11.1
### Quiz Layer: Vanilla JavaScript + localStorage
- Total control over markup, styling, and behaviour
- localStorage persists state across page loads without a backend
- No third-party dependency that can go stale
- Multiple choice and true/false work with the same pattern
- Easy to extend (multi-question flow, score totals) without being locked into a library's API
### Typography / Fonts
- External font loading adds a render-blocking request
- GDPR concern for EU-based learners (Google Fonts logs IP addresses)
- System fonts load instantly and look correct on both Windows (Segoe UI) and macOS (SF Pro)
- Engineers viewing the site on corporate proxies often have Google Fonts blocked
### Exercise Delivery: GitHub Codespaces + devcontainer
- The biggest barrier for C# engineers moving to TypeScript is Node.js version mismatches, npm errors, and browser install failures on corporate machines. Codespaces eliminates all of this.
- Playwright's official Docker image is maintained by Microsoft and pins correct Node + browser versions.
- Students can run headless tests in a Codespace without any display server configuration.
- GitHub provides 60 free hours/month per user on the free tier — sufficient for 10-12 two-hour sessions.
### GitHub Pages Configuration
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
## Exercise Delivery Options
### Option A: GitHub Codespaces (RECOMMENDED)
### Option B: Template Repository + Local Clone
### Option C: CodePen / Stackblitz Embeds
### Recommended Delivery Architecture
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
<!-- GSD:stack-end -->

<!-- GSD:conventions-start source:CONVENTIONS.md -->
## Conventions

Conventions not yet established. Will populate as patterns emerge during development.
<!-- GSD:conventions-end -->

<!-- GSD:architecture-start source:ARCHITECTURE.md -->
## Architecture

Architecture not yet mapped. Follow existing patterns found in the codebase.
<!-- GSD:architecture-end -->

<!-- GSD:workflow-start source:GSD defaults -->
## GSD Workflow Enforcement

Before using Edit, Write, or other file-changing tools, start work through a GSD command so planning artifacts and execution context stay in sync.

Use these entry points:
- `/gsd:quick` for small fixes, doc updates, and ad-hoc tasks
- `/gsd:debug` for investigation and bug fixing
- `/gsd:execute-phase` for planned phase work

Do not make direct repo edits outside a GSD workflow unless the user explicitly asks to bypass it.
<!-- GSD:workflow-end -->



<!-- GSD:profile-start -->
## Developer Profile

> Profile not yet configured. Run `/gsd:profile-user` to generate your developer profile.
> This section is managed by `generate-claude-profile` -- do not edit manually.
<!-- GSD:profile-end -->
