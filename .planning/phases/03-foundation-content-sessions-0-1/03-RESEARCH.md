# Phase 3: Foundation Content (Sessions 0–1) — Research

**Researched:** 2026-04-07
**Domain:** Static HTML content authoring — session page structure, CSS component extension, TypeScript/C# pedagogical bridges
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**D-01: Bridge callout — A+B hybrid with shared `.bridge` CSS class**
- Side-by-side code block when syntax is being compared (left panel: C#/Reqnroll; right panel: TypeScript/Playwright)
- Text callout box when bridging concepts where code isn't the point
- Both use `.bridge` CSS class for visual identity: border-left accent, background tint, "C# → Playwright" label
- Chosen over: side-by-side only (too verbose for concept bridges), text-only (loses syntax comparison power), inline prose (too easy to skip)

**D-02: "Why this matters" box — Skill preview + pain-point combo**
- Two elements: "By the end of this session you can…" (1–3 bullets) + "Without this, you'd…" (1 sentence)
- Appears before ANY instructional content — first thing after `<h1>`
- Use an existing callout variant from `css/components.css` (planner must select which variant fits)

**D-03: TypeScript Primer scope (Session 1)**
- Goal: read and understand confidently, NOT write from memory
- In scope: types + type inference, interfaces and type aliases (C# class analogy), async/await mental model (C# Task analogy), type erasure demo (compiled JS output shown side-by-side)
- Out of scope: generics, decorators, enums, advanced utility types

**D-04: 2-hour constraint for Session 1**
- Theory + reading exercises only — no writing exercise
- Ends with a reading comprehension check, not a coding task

**D-05: Session 0 — Codespaces-only**
- No local setup instructions
- Include: "If your organisation blocks Codespaces, contact your instructor — a local setup guide is available separately."
- Exercise: fork repo → open Codespace on `session-00-starter` → run `npx playwright test` → confirm "0 passed" or "No tests found"

### Claude's Discretion

- Exact prose wording for session introductions, learning objectives, and body text
- Number and specific content of C# bridge callouts per session (minimum 1 per session)
- Whether to use `<details>`/`<summary>` for optional "deeper dive" sections
- Exact CSS class name for bridge callout (`.bridge`, `.cs-bridge`, `.concept-bridge`, etc.)
- Internal section structure within each session (headers, sub-sections)

### Deferred Ideas (OUT OF SCOPE)

- Local setup instructions for corporate-restricted environments — note in Session 0 with "contact instructor" text only
- Reading comprehension quiz for Session 1 — defer to Phase 4 quiz pattern if needed
- Video/animated type erasure demo — static site constraint, out of scope
</user_constraints>

---

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| CONT-01 | Session 0 — Environment setup: Codespaces link, fork instructions, verify Playwright runs (`npx playwright test`) | Codespace URL format, exercise repo branch pattern (`session-00-starter`), `btn-exercise` CSS class for CTA |
| CONT-02 | Session 1 — TypeScript for C# developers: types, interfaces, classes, modules, async/await mental model, type erasure demo (compiled JS output shown) | Type erasure demo pattern, side-by-side code layout, Highlight.js language classes for TS and JS |
| LEARN-01 | Each session page opens with a "Why this matters" box before any instructional content | `callout-note` class in `css/components.css` is the right variant; box structure (skills + pain-point) documented |
| LEARN-03 | Each session page includes at least one explicit C#+Reqnroll → Playwright concept bridge callout | New `.bridge` CSS component needed; hybrid format (side-by-side code + text-only) documented with code examples |
</phase_requirements>

---

## Summary

Phase 3 creates two HTML session pages — `sessions/session-00.html` (Environment Setup) and `sessions/session-01.html` (TypeScript Primer) — by extending the existing `sessions/session-template.html` structural pattern. Both phases are primarily content work: writing HTML that uses already-established CSS and JS infrastructure from Phase 1.

The critical infrastructure finding is that `css/components.css` has all needed callout primitives (`.callout`, `.callout-note`, `.callout-warning`, `.callout-tip`, `.exercise-block`, `.btn-exercise`) but **does not yet have a bridge callout component**. The `.bridge` CSS class must be added to `css/components.css` as a new component. This is the only CSS authoring task in Phase 3.

For content, Session 0 is primarily a procedural walkthrough (fork → Codespace → run test). Session 1 is the more complex page: it must convey TypeScript's type system to engineers who have never seen it, using C# analogies, and close with a type erasure demo that proves types vanish at runtime. Both pages require the "Why this matters" box as first content, and both require at least one bridge callout.

**Primary recommendation:** Treat each session page as a distinct authoring task. Author Session 0 first (simpler, mostly procedural content). Then author Session 1 (richer, more sections, type erasure demo). Add the `.bridge` CSS in a single task before authoring either page.

---

## Standard Stack

### Core (All from Phase 1 — already in place)

| Asset | Version/Location | Purpose | Status |
|-------|-----------------|---------|--------|
| `sessions/session-template.html` | `/sessions/session-template.html` | Structural base to copy for both pages | EXISTS — copy verbatim |
| `css/components.css` | `/css/components.css` | Callout variants, exercise blocks, quiz classes | EXISTS — read before adding |
| `css/tokens.css` | `/css/tokens.css` | All CSS custom properties (colors, spacing, radii) | EXISTS — use tokens only |
| `js/nav.js` | `/js/nav.js` | Sidebar active-state — automatic, no changes needed | EXISTS |
| `js/utils.js` | `/js/utils.js` | Copy button on all `<pre>` blocks — automatic | EXISTS |
| Highlight.js | 11.11.1 (CDN) | TypeScript + JavaScript syntax highlighting | EXISTS in template |
| Pico CSS | 2.1.1 classless (CDN) | Base styling | EXISTS in template |

### New CSS Needed

| Component | Class Name | Location | What it adds |
|-----------|-----------|----------|-------------|
| Bridge callout (text variant) | `.bridge` | `css/components.css` | border-left accent, background tint, "C# → Playwright" label |
| Bridge callout (code comparison variant) | `.bridge.bridge--code` or `.bridge-code` | `css/components.css` | Two-column grid layout for side-by-side `<pre>` blocks on desktop; stacked on mobile |

**Installation:** No npm installs. All dependencies load from CDN already configured in template.

---

## Architecture Patterns

### Recommended Page Structure

Each session page follows this content order:

```
<h1>[Session N: Title]</h1>

<!-- 1. "Why this matters" box — FIRST, before any instruction -->
<div class="callout callout-note">
  <strong>Why this matters</strong>
  <ul>By the end of this session you can…</ul>
  <p>Without this, you'd…</p>
</div>

<!-- 2. Section content blocks (h2 sections with prose + code) -->
<!-- 3. Bridge callouts (inline, wherever the concept analogy lands) -->
<!-- 4. Exercise block (at the bottom) -->

<div class="exercise-block">...</div>

<!-- 5. Prev/Next nav -->
<nav class="prev-next">...</nav>
```

### Pattern 1: HTML Page Scaffold (copy from template)

Copy `sessions/session-template.html` verbatim. Change:
1. `<title>` — update to session title
2. `<h1>` — update to session title
3. Replace template content between `<h1>` and `<nav class="prev-next">`
4. Update prev/next links at the bottom
5. The sidebar nav HTML is identical across all pages — copy verbatim, no modification

**Source:** `sessions/session-template.html` (confirmed present)

```html
<!-- Head section — identical across all session pages -->
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <!-- UPDATE: Change href to /your-repo-name/ when deploying to GitHub Pages -->
  <base href="/">
  <title>Session 0: Environment Setup | Playwright for QA Engineers</title>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@picocss/pico@2.1.1/css/pico.classless.min.css">
  <link rel="stylesheet" href="css/tokens.css">
  <link rel="stylesheet" href="css/layout.css">
  <link rel="stylesheet" href="css/components.css">
  <link rel="stylesheet" href="css/syntax.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/highlight.js/11.11.1/styles/atom-one-dark.min.css">
</head>
```

**Note on `<base href="/">`:** The template uses `href="/"` for local dev. The `<!-- UPDATE -->` comment marks where to change for GitHub Pages deploy. Do NOT change this during Phase 3 — it gets updated in the deploy step.

### Pattern 2: "Why This Matters" Box (D-02)

Use the existing `.callout .callout-note` combination from `css/components.css`. Blue left-border accent, light blue tint background. This variant signals informational/context rather than warning or tip — correct semantic fit for a session preview.

```html
<!-- First content after <h1> — no other content before this -->
<div class="callout callout-note">
  <p><strong>Why this matters</strong></p>
  <ul>
    <li>You can open a Codespace and run <code>npx playwright test</code> without any local install</li>
    <li>You understand what "the test runner found 0 tests" means — and why it's a success</li>
  </ul>
  <p>Without this, you'd spend your first session debugging Node.js install errors instead of writing tests.</p>
</div>
```

**Color reference from `components.css`:**
- `.callout-note`: `background: rgba(97, 175, 239, 0.1)`, `border-color: #61afef` (blue)
- `.callout-tip`: `background: rgba(76, 175, 80, 0.1)`, `border-color: var(--color-success)` (green)
- `.callout-warning`: `background: rgba(229, 192, 123, 0.1)`, `border-color: #e5c07b` (yellow)

Decision: `.callout-note` (blue) is the right choice for the "Why this matters" box — informational framing, not a tip or warning.

### Pattern 3: Bridge Callout — Text Variant (new CSS needed)

For concept bridges where code isn't the point (e.g., "Codespace = your dev environment", "TypeScript interfaces are like C# classes").

**New CSS to add to `css/components.css`:**

```css
/* ─── C# → Playwright Bridge Callouts ───────────────────────── */

/* Shared bridge identity — both text and code variants */
.bridge {
  border-left: 4px solid var(--color-accent);
  background: rgba(233, 69, 96, 0.07);
  border-radius: var(--border-radius-md);
  padding: var(--spacing-md) var(--spacing-lg);
  margin: var(--spacing-lg) 0;
}

.bridge::before {
  content: 'C# \2192 Playwright';
  display: block;
  font-size: var(--font-size-sm);
  font-weight: 700;
  color: var(--color-accent);
  text-transform: uppercase;
  letter-spacing: 0.06em;
  margin-bottom: var(--spacing-sm);
}

/* Code comparison variant — side-by-side pre blocks */
.bridge-code {
  border-left: 4px solid var(--color-accent);
  background: rgba(233, 69, 96, 0.07);
  border-radius: var(--border-radius-md);
  padding: var(--spacing-md) var(--spacing-lg);
  margin: var(--spacing-lg) 0;
}

.bridge-code::before {
  content: 'C# \2192 Playwright';
  display: block;
  font-size: var(--font-size-sm);
  font-weight: 700;
  color: var(--color-accent);
  text-transform: uppercase;
  letter-spacing: 0.06em;
  margin-bottom: var(--spacing-sm);
}

.bridge-code .bridge-panels {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: var(--spacing-md);
}

.bridge-code .bridge-panels pre {
  margin: 0;
}

.bridge-panel-label {
  font-size: var(--font-size-sm);
  color: var(--color-text-muted);
  font-weight: 600;
  margin-bottom: var(--spacing-xs);
}

/* Stack vertically on mobile */
@media (max-width: 768px) {
  .bridge-code .bridge-panels {
    grid-template-columns: 1fr;
  }
}
```

**Usage — text variant:**

```html
<div class="bridge">
  <p>A <strong>Codespace</strong> is your development environment, pre-configured and ready to run — 
  the same concept as a corporate dev VM, but hosted on GitHub and accessible in your browser 
  with one click. You don't install anything locally.</p>
</div>
```

**Usage — code comparison variant:**

```html
<div class="bridge-code">
  <div class="bridge-panels">
    <div>
      <p class="bridge-panel-label">C# / Reqnroll</p>
      <pre><code class="language-csharp">[When("I log in as {string}")]
public async Task Login(string username)
{
    // step definition body
}</code></pre>
    </div>
    <div>
      <p class="bridge-panel-label">TypeScript / Playwright</p>
      <pre><code class="language-typescript">test('log in as standard user', async ({ page }) => {
  // test body
});</code></pre>
    </div>
  </div>
</div>
```

**Note:** Highlight.js supports `language-csharp` class for C# syntax highlighting — confirmed in Highlight.js 11.x bundle. The template already loads the TypeScript language pack; C# is in the default bundle.

### Pattern 4: Type Erasure Demo (Session 1 — CONT-02)

Show a TypeScript file with an interface and typed function, then the compiled JavaScript output side by side. The key pedagogical point: types exist only in the `.ts` source; the `.js` output the browser runs has none of them.

This is NOT a bridge callout — it's a standalone section with two code blocks and explanatory text between them.

```html
<h2>TypeScript is Erased at Runtime</h2>
<p>TypeScript types only exist during development. When TypeScript compiles to JavaScript, 
all type annotations are removed. The browser (and Node.js) never see them.</p>

<p>Here is a typed TypeScript file:</p>
<pre data-filename="login.ts"><code class="language-typescript">interface Credentials {
  username: string;
  password: string;
}

function buildLoginUrl(creds: Credentials): string {
  return `https://www.saucedemo.com/?user=${creds.username}`;
}

const user: Credentials = {
  username: 'standard_user',
  password: 'secret_sauce',
};</code></pre>

<p>After <code>tsc</code> compiles it, the JavaScript output looks like this — 
notice that the interface, the type annotations, and the return type are completely gone:</p>
<pre data-filename="login.js (compiled output)"><code class="language-javascript">function buildLoginUrl(creds) {
  return `https://www.saucedemo.com/?user=${creds.username}`;
}

const user = {
  username: 'standard_user',
  password: 'secret_sauce',
};</code></pre>

<div class="callout callout-tip">
  <p><strong>Key insight:</strong> TypeScript is a development tool, not a runtime. 
  It catches mistakes before you run your tests. At test execution time, 
  Node.js runs pure JavaScript — it has never heard of TypeScript.</p>
</div>
```

**The `data-filename` attribute** is already supported by `css/components.css`:

```css
pre[data-filename]::before {
  content: attr(data-filename);
  /* ... displays as a label above the code block */
}
```

This is confirmed in `css/components.css` lines 69–78. Use it to label the `.ts` source vs `.js` compiled output.

### Pattern 5: Codespace Exercise Block (Session 0)

The exercise block at the bottom of Session 0. Uses the existing `.exercise-block` and `.btn-exercise` classes.

```html
<div class="exercise-block">
  <h3>Session 0 Exercise</h3>
  <ol>
    <li>Click the button below to open the exercise repo in a GitHub Codespace</li>
    <li>When prompted, click <strong>Fork repository</strong> to create your own copy</li>
    <li>Wait for the Codespace to finish building (this takes 1–2 minutes the first time)</li>
    <li>In the terminal, run: <code>npx playwright test</code></li>
    <li>You should see <em>"No tests found"</em> or <em>"0 passed"</em> — this is correct. 
        The environment is working.</li>
  </ol>

  <a class="btn-exercise"
     href="https://github.com/codespaces/new?repo=OWNER/playwright-course-exercises&ref=session-00-starter"
     target="_blank"
     rel="noopener noreferrer">
    Open in GitHub Codespaces
  </a>

  <p><small>If your organisation blocks Codespaces, contact your instructor — 
  a local setup guide is available separately.</small></p>
</div>
```

**IMPORTANT:** The Codespace URL contains `OWNER/playwright-course-exercises` as a placeholder. The actual owner/repo name must be substituted when Phase 2's exercise repo is pushed to GitHub. The planner should flag this as a step: "Update Codespace URL with real owner/repo before marking session-00 complete."

### Pattern 6: Prev/Next Navigation

Copy verbatim from template. Session 00 has no "previous" — use a home link or suppress the prev side.

```html
<!-- Session 00 — no previous session -->
<nav class="prev-next">
  <a href="index.html">← Course Home</a>
  <a href="sessions/session-01.html">Next: Session 1 →</a>
</nav>

<!-- Session 01 -->
<nav class="prev-next">
  <a href="sessions/session-00.html">← Session 0: Environment Setup</a>
  <a href="sessions/session-02.html">Next: Session 2: First Test →</a>
</nav>
```

**Note on paths:** Session pages live in `sessions/` subdirectory. With `<base href="/">`, hrefs resolve from the site root, so `sessions/session-01.html` (not `./session-01.html`) is correct. This matches the existing template's prev/next links.

### Anti-Patterns to Avoid

- **Inline `style="..."` attributes:** Violates CLAUDE.md pattern. Put all styles in `css/components.css` using existing tokens.
- **New CSS files:** Do not create additional CSS files. Add bridge callout CSS to `css/components.css` only.
- **Changing sidebar nav HTML:** The sidebar is identical across all pages. Do not modify it — it is copied verbatim from `index.html`/`session-template.html`.
- **Changing `<base href>`:** Do not modify. The `<!-- UPDATE -->` comment already marks this for the deploy step.
- **Linking to `session-02.html` from Session 1's content sections:** Session 2 does not exist yet. The prev/next link at the bottom is fine (placeholder); do not add in-content "next session" forward references to non-existent pages.
- **Using document-relative paths** (`../css/components.css`): The template uses root-relative paths via `<base href="/">`. Keep this consistent.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Syntax highlighting | Custom CSS token coloring | Highlight.js (already loaded in template) | Language grammars are complex; Highlight.js handles TS + C# + JS already |
| Copy button on code blocks | Custom JS per page | `js/utils.js` (already in template) | Automatic on all `<pre>` blocks — no code needed |
| Sidebar active state | `if (currentPage === ...)` per page | `js/nav.js` (already in template) | Already handles URL matching — no code needed |
| Callout boxes | Custom `<div>` with inline styles | `.callout .callout-note/tip/warning` in `components.css` | Already styled, accessible, consistent |
| Exercise CTA button | Custom styled `<a>` | `.btn-exercise` in `components.css` | Already styled with hover states |
| Two-column layout | Custom `display: flex` | `.bridge-panels` grid (new, defined above) | Needs mobile collapse — the CSS pattern above handles it |

**Key insight:** Phase 3 is almost entirely HTML content authoring. The only new code is a CSS component (bridge callout). Everything else reuses Phase 1 infrastructure.

---

## Common Pitfalls

### Pitfall 1: Codespace URL Placeholder Not Updated
**What goes wrong:** The `btn-exercise` link in Session 0 uses `OWNER/playwright-course-exercises` as a placeholder. If published without updating, learners get a 404 GitHub page.
**Why it happens:** The Phase 2 exercise repo owner/name is not known until it's pushed to GitHub.
**How to avoid:** Add an explicit step in the plan: "After Phase 2 exercise repo is confirmed pushed, update the Codespace URL in `session-00.html`." Mark the URL in the HTML with a comment: `<!-- TODO: update OWNER to actual GitHub username -->`
**Warning signs:** URL still contains the literal string `OWNER` when reviewing before merge.

### Pitfall 2: Bridge Callout CSS Not Added Before Session Pages Are Authored
**What goes wrong:** Session HTML references `.bridge` and `.bridge-code` classes that don't exist yet — pages render without the bridge styling, making callouts invisible.
**Why it happens:** CSS and HTML tasks ordered incorrectly.
**How to avoid:** Plan the `.bridge` CSS task as Wave 0 / first task, before either session HTML page is authored.

### Pitfall 3: C# Code Block Not Syntax-Highlighted
**What goes wrong:** `<code class="language-csharp">` blocks render as plain text.
**Why it happens:** The session template loads the `typescript.min.js` language pack explicitly, but C# is in Highlight.js's default bundle — it should highlight automatically. However, if the language pack override causes issues, it might not.
**How to avoid:** Highlight.js 11.x default bundle includes C# (`csharp`). The `language-csharp` class is correct. Test the page in-browser after authoring. If C# blocks don't highlight, add the explicit C# language pack CDN tag.
**Language pack URL if needed:** `https://cdnjs.cloudflare.com/ajax/libs/highlight.js/11.11.1/languages/csharp.min.js`

### Pitfall 4: "Why This Matters" Box Not First
**What goes wrong:** LEARN-01 acceptance criterion fails — the box appears after the first `<h2>` instead of immediately after `<h1>`.
**Why it happens:** Natural tendency to write an intro paragraph before the box.
**How to avoid:** The template structure is explicit: `<h1>` → `<div class="callout callout-note">` → first `<h2>`. No prose between `<h1>` and the callout box.

### Pitfall 5: Session 1 Scope Creep (D-03)
**What goes wrong:** Content author adds generics, decorators, or module import/export detail — session runs over 2 hours.
**Why it happens:** TypeScript has many features; it's natural to want to be comprehensive.
**How to avoid:** D-03 and D-04 are locked decisions. If a TypeScript feature is not needed to read a Playwright test, it does not appear in Session 1. Generics appear in Session 8 (fixtures). Module imports appear only when the first `import { test, expect }` line is shown in Session 2.

### Pitfall 6: Side-by-Side Code Blocks Too Wide on Narrow Screens
**What goes wrong:** `.bridge-panels` grid causes horizontal overflow on tablet/mobile viewports.
**Why it happens:** Two columns of code with full syntax highlighting + padding can exceed 768px.
**How to avoid:** The CSS pattern above includes `@media (max-width: 768px) { grid-template-columns: 1fr; }` — the existing breakpoint from `layout.css`. Verify on mobile viewport after authoring.

### Pitfall 7: Session Pages Linked from Sidebar But Not Reachable
**What goes wrong:** `index.html` and all session pages already link to `sessions/session-00.html` and `sessions/session-01.html` in the sidebar. If the files don't exist, users get 404s from the sidebar nav on any page.
**Why it happens:** The sidebar was authored during Phase 1 with placeholder links.
**How to avoid:** Both session files must be created as part of Phase 3. This is expected — Phase 3 creates both files. No partial "one session" delivery is acceptable.

---

## Code Examples

### Complete Session 0 Content Skeleton

```html
<!-- After <h1>Session 0: Environment Setup</h1> -->

<div class="callout callout-note">
  <p><strong>Why this matters</strong></p>
  <ul>
    <li>You can open your exercise environment with one click — no Node.js install, no npm errors</li>
    <li>You can confirm Playwright is installed and ready before writing a single line of code</li>
  </ul>
  <p>Without this, you'd spend the first session debugging your local environment instead of learning Playwright.</p>
</div>

<h2>What Is a Codespace?</h2>
<p>A GitHub Codespace is a cloud-hosted development environment. It runs VS Code in your browser,
with Node.js, Playwright browsers, and all extensions already installed. You don't install anything locally.</p>

<div class="bridge">
  <p>If you've used a team dev VM or a pre-configured corporate workstation before, a Codespace is the same idea —
  except it spins up in 60 seconds and lives on GitHub, not on your corporate network.</p>
</div>

<h2>Step 1: Fork the Exercise Repo</h2>
<!-- fork instructions -->

<h2>Step 2: Open Your Codespace</h2>
<!-- open instructions -->

<h2>Step 3: Verify Playwright Is Ready</h2>
<p>In the Codespace terminal, run:</p>
<pre><code class="language-bash">npx playwright test</code></pre>
<p>You will see one of these outputs — both mean success:</p>
<pre><code class="language-bash">No tests found
# or
0 passed (0ms)</code></pre>

<div class="callout callout-tip">
  <p><strong>Why "no tests found" is a success:</strong> The exercise repo starts with an empty <code>/tests</code>
  directory. Playwright found nothing to run — and exited cleanly. In Session 2 you will write the first test
  that goes into this directory.</p>
</div>

<div class="exercise-block">
  <h3>Session 0 Exercise</h3>
  <!-- exercise steps + Codespaces button -->
</div>
```

### Complete Session 1 Content Skeleton

```html
<!-- After <h1>Session 1: TypeScript Primer</h1> -->

<div class="callout callout-note">
  <p><strong>Why this matters</strong></p>
  <ul>
    <li>You can read any TypeScript snippet in this course without confusion</li>
    <li>You understand why Playwright uses TypeScript and what benefit it gives you</li>
    <li>You know that TypeScript types do not exist when your tests actually run</li>
  </ul>
  <p>Without this, the type annotations in every Playwright code block would feel like noise,
  and you wouldn't know when to trust them.</p>
</div>

<h2>TypeScript Is JavaScript with Labels</h2>
<!-- intro prose -->

<h2>Types and Type Inference</h2>
<!-- string, number, boolean, arrays, union types -->

<div class="bridge-code">
  <div class="bridge-panels">
    <div>
      <p class="bridge-panel-label">C#</p>
      <pre><code class="language-csharp">string username = "standard_user";
int retryCount = 3;
bool isLoggedIn = false;</code></pre>
    </div>
    <div>
      <p class="bridge-panel-label">TypeScript</p>
      <pre><code class="language-typescript">const username: string = 'standard_user';
const retryCount: number = 3;
const isLoggedIn: boolean = false;

// TypeScript can also infer the type:
const username2 = 'standard_user'; // type: string (inferred)</code></pre>
    </div>
  </div>
</div>

<h2>Interfaces and Type Aliases</h2>
<!-- C# class analogy -->

<div class="bridge-code">
  <div class="bridge-panels">
    <div>
      <p class="bridge-panel-label">C#</p>
      <pre><code class="language-csharp">public class LoginCredentials
{
    public string Username { get; set; }
    public string Password { get; set; }
}</code></pre>
    </div>
    <div>
      <p class="bridge-panel-label">TypeScript</p>
      <pre><code class="language-typescript">interface LoginCredentials {
  username: string;
  password: string;
}</code></pre>
    </div>
  </div>
</div>

<h2>async/await</h2>

<div class="bridge-code">
  <div class="bridge-panels">
    <div>
      <p class="bridge-panel-label">C#</p>
      <pre><code class="language-csharp">public async Task&lt;bool&gt; LoginAsync()
{
    await driver.FindElement(...).ClickAsync();
    return true;
}</code></pre>
    </div>
    <div>
      <p class="bridge-panel-label">TypeScript / Playwright</p>
      <pre><code class="language-typescript">async function login(page: Page): Promise&lt;void&gt; {
  await page.getByRole('button', { name: 'Login' }).click();
}</code></pre>
    </div>
  </div>
</div>

<div class="bridge">
  <p>Same keyword (<code>async</code>), same concept (don't block — wait for the operation to finish).
  The main difference: C# uses <code>Task&lt;T&gt;</code> for the return type; TypeScript uses <code>Promise&lt;T&gt;</code>.
  In practice, when you see <code>await</code> in a Playwright test, read it as "wait for the browser to finish this action."</p>
</div>

<h2>TypeScript Is Erased at Runtime</h2>
<!-- type erasure demo — see Pattern 4 above for full code -->

<!-- Reading comprehension check (no quiz component — simple prose questions) -->
<h2>Reading Check</h2>
<!-- brief inline reading comprehension, no quiz component per D-04 -->
```

### Highlight.js Language Classes Reference

| Language | `class` value | Notes |
|----------|--------------|-------|
| TypeScript | `language-typescript` | Explicitly loaded in template (`typescript.min.js`) |
| JavaScript | `language-javascript` | In default Highlight.js bundle |
| C# | `language-csharp` | In default bundle — test in browser |
| Bash/shell | `language-bash` | In default bundle |

---

## State of the Art

| Old Approach | Current Approach | Impact |
|--------------|-----------------|--------|
| Separate C# CDN script for highlighting | Highlight.js default bundle includes C# | No extra `<script>` tag needed — verify in browser |
| Per-page bridge callout custom styles | Shared `.bridge` class in `components.css` | Visual consistency across all sessions |
| Text-only TypeScript intros | Side-by-side C#/TS comparison | More impactful for the target audience |

**Deprecated/outdated:**
- The `ARCHITECTURE.md` research doc references a `data/quiz/` pattern with JSON files fetched by `quiz.js` — this is the Phase 4 quiz architecture, not needed in Phase 3 (Session 1 ends with a prose reading check, not a quiz component).

---

## Open Questions

1. **Exercise repo owner/name not yet known**
   - What we know: Phase 2 created the exercise repo scaffold locally; the Codespace URL needs the real GitHub owner/repo name
   - What's unclear: Has Phase 2's repo been pushed to GitHub yet? What is the owner account?
   - Recommendation: Add a TODO comment in Session 0's Codespace button href and flag it as a required update before the page is complete. Do not block Session 0 content authoring on this.

2. **C# syntax highlighting verification needed**
   - What we know: Highlight.js 11.x includes C# in the default bundle; `language-csharp` is the correct class
   - What's unclear: Whether the template's explicit `typescript.min.js` override causes any interference
   - Recommendation: After authoring Session 1, open in a browser and verify C# blocks render with color. If not, add: `<script src="https://cdnjs.cloudflare.com/ajax/libs/highlight.js/11.11.1/languages/csharp.min.js"></script>` after the TypeScript pack script.

3. **Reading comprehension check format for Session 1 end**
   - What we know: D-04 says "reading comprehension check, not a coding task"; quizzes are deferred to Phase 4
   - What's unclear: Should this be a static list of "can you answer these questions?" or an interactive quiz component?
   - Recommendation: Use a `<div class="callout callout-tip">` with 3–4 prose questions as a self-check. No JS interaction. This fits D-04 and the "no quiz in Session 1" deferral.

---

## Environment Availability

Step 2.6: SKIPPED — Phase 3 is purely HTML/CSS content authoring. No external tools, services, or runtimes are required beyond a text editor and a browser to verify output.

---

## Validation Architecture

`nyquist_validation` is `true` in `.planning/config.json`. However, Phase 3 produces static HTML/CSS files. There is no automated test framework applicable.

### Test Framework

| Property | Value |
|----------|-------|
| Framework | Manual browser verification (no automated test runner for static HTML) |
| Config file | None |
| Quick run command | Open `sessions/session-00.html` and `sessions/session-01.html` in browser via local server |
| Full suite command | Same — visual inspection |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| CONT-01 | Session 0 page exists, Codespace link present, step instructions complete | Manual visual | Open `sessions/session-00.html` in browser | ❌ Wave 0 (file to be created) |
| CONT-02 | Session 1 page exists, type erasure demo present, TypeScript/C# syntax highlighted | Manual visual | Open `sessions/session-01.html` in browser | ❌ Wave 0 (file to be created) |
| LEARN-01 | "Why this matters" box appears before first `<h2>` on both pages | Manual visual / grep | `grep -n "callout-note" sessions/session-0*.html` | ❌ Wave 0 |
| LEARN-03 | At least one `.bridge` or `.bridge-code` element on each page | Manual visual / grep | `grep -n "class=\"bridge" sessions/session-0*.html` | ❌ Wave 0 |

### Sampling Rate

- **Per task commit:** Open changed page in browser, verify the section just authored renders correctly
- **Per wave merge:** Full visual review of both pages — all sections, all callouts, syntax highlighting, prev/next links, active sidebar state
- **Phase gate:** Both pages fully authored and visually verified in browser before marking Phase 3 complete

### Wave 0 Gaps

- [ ] `sessions/session-00.html` — covers CONT-01, LEARN-01, LEARN-03
- [ ] `sessions/session-01.html` — covers CONT-02, LEARN-01, LEARN-03
- [ ] `css/components.css` bridge callout CSS addition — required before either session page is authored

*(No automated test framework needed — static HTML authoring verified visually in browser)*

---

## Project Constraints (from CLAUDE.md)

All directives from CLAUDE.md apply. Key ones relevant to Phase 3:

| Directive | Phase 3 Implication |
|-----------|-------------------|
| HTML5 + CSS3 only — no build step | No JavaScript frameworks in session content. Bridge callout is CSS only. |
| Pico CSS v2.1.1 classless CDN | Already in template — do not change CDN URL |
| Highlight.js 11.11.1 CDN | Already in template — use `language-typescript`, `language-javascript`, `language-csharp` classes |
| Sidebar HTML duplicated (not JS-injected) | Copy sidebar verbatim from `session-template.html` — do not modify |
| Audience: C#+Reqnroll, no JS/TS experience | Every TypeScript concept needs a C# analogy. Never assume knowledge of `async/await` in JavaScript context. |
| System font stack (no Google Fonts) | No `<link>` to Google Fonts — already absent from template |
| No inline styles | All visual styling through CSS classes only |
| GitHub Codespaces for exercises | Session 0 must have the Codespace button as primary exercise path |
| GSD workflow enforcement | Do not make direct edits outside a GSD workflow |

---

## Sources

### Primary (HIGH confidence)

- **Codebase: `sessions/session-template.html`** — confirmed structure, script loading order, sidebar nav HTML
- **Codebase: `css/components.css`** — confirmed all existing callout classes (`.callout`, `.callout-note`, `.callout-tip`, `.callout-warning`), exercise block classes (`.exercise-block`, `.btn-exercise`), `pre[data-filename]::before` pattern
- **Codebase: `css/tokens.css`** — confirmed all custom property names used in bridge CSS examples
- **Codebase: `css/layout.css`** — confirmed `@media (max-width: 768px)` breakpoint, `.content` max-width constraint
- **`.planning/phases/03-foundation-content-sessions-0-1/03-CONTEXT.md`** — all locked decisions (D-01 through D-05)
- **`.planning/REQUIREMENTS.md`** — CONT-01, CONT-02, LEARN-01, LEARN-03 acceptance criteria

### Secondary (MEDIUM confidence)

- **`.planning/research/STACK.md`** — Highlight.js 11.x default bundle contents, language support
- **`.planning/research/ARCHITECTURE.md`** — exercise block pattern, `data-filename` attribute convention
- **`.planning/phases/02-exercise-infrastructure/02-CONTEXT.md`** — Codespace URL format, `session-00-starter` branch name confirmed

### Tertiary (LOW confidence — verify in browser)

- C# (`language-csharp`) in Highlight.js 11.x default bundle — from Highlight.js docs; verify renders correctly in browser after authoring

---

## Metadata

**Confidence breakdown:**
- HTML page structure: HIGH — template exists, patterns confirmed from codebase inspection
- CSS bridge component: HIGH — tokens and existing component patterns confirmed; new CSS follows established conventions
- Content scope for Session 1: HIGH — D-03 and D-04 are locked decisions
- C# syntax highlighting: MEDIUM — class name confirmed from Highlight.js docs; render quality needs browser verification
- Codespace URL: MEDIUM — URL format confirmed from Phase 2 context; owner/repo placeholder must be resolved post-Phase-2

**Research date:** 2026-04-07
**Valid until:** This research is against a stable, locally-inspected codebase with no external dependencies. Valid until the codebase changes.
