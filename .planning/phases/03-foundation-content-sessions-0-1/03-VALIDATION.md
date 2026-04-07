---
phase: 3
slug: foundation-content-sessions-0-1
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-04-07
---

# Phase 3 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | Manual browser verification (no automated test runner for static HTML) |
| **Config file** | None |
| **Quick run command** | `python3 -m http.server 8080` then open `http://localhost:8080/sessions/session-00.html` or `session-01.html` |
| **Full suite command** | Visual inspection of both pages with all sections, callouts, code highlighting, sidebar, prev/next links |
| **Estimated runtime** | ~2 minutes (manual) |

---

## Sampling Rate

- **After every task commit:** Open changed page in browser, verify the section just authored renders correctly
- **After every plan wave:** Full visual review of both pages — all sections, callouts, syntax highlighting, prev/next links, active sidebar state
- **Before `/gsd:verify-work`:** Both pages fully authored and visually verified in browser
- **Max feedback latency:** ~2 minutes

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|-----------|-------------------|-------------|--------|
| 3-01-01 | 01 | 0 | LEARN-03 | grep | `grep -n "bridge" css/components.css` | ✅ existing | ⬜ pending |
| 3-02-01 | 02 | 1 | CONT-01, LEARN-01, LEARN-03 | Manual visual + grep | `grep -n "callout-note\|bridge" sessions/session-00.html` | ❌ Wave 0 | ⬜ pending |
| 3-03-01 | 03 | 2 | CONT-02, LEARN-01, LEARN-03 | Manual visual + grep | `grep -n "callout-note\|bridge\|type-erasure" sessions/session-01.html` | ❌ Wave 0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `css/components.css` — add `.bridge` (text callout) and `.bridge-code` (two-column grid) CSS classes before session pages are authored
- [ ] `sessions/session-00.html` — file created from template (stub)
- [ ] `sessions/session-01.html` — file created from template (stub)

*Both session HTML files and the CSS addition must exist before wave 1 authoring begins.*

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Session 0 Codespace button opens correct URL | CONT-01 | External URL, no automated checker | Click link, verify GitHub Codespace launch page appears for correct repo/branch |
| "Why this matters" box appears before first `<h2>` | LEARN-01 | Visual order check | Scroll to top of each page; box must precede all instructional headings |
| C# syntax in `.bridge-code` highlights correctly | LEARN-03 | Browser rendering, not DOM structure | Open page in browser; verify C# panel is colored, not plain text |
| Type erasure demo: TypeScript and compiled JS shown side-by-side | CONT-02 | Visual layout check | Verify two code blocks labeled `.ts` and `.js` appear in sequence in Session 1 |
| Session 1 reading comprehension check appears at end | CONT-02 | Content placement | Scroll to end of Session 1; verify self-check callout is last content section |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 120s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
