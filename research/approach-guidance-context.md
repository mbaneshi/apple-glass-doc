# Research context: Apple Glass Doc & GlassForge — approach guidance

This file gives **research context** and a **ready-to-use prompt** to ask Claude for structured guidance on which approach to take for the Apple design/Liquid Glass ecosystem (apple-glass-doc, GlassForge, UI kit, modernization).

---

## 1. Research context (for Claude)

### What exists today

**apple-glass-doc** (this repo):

- **Goal:** Design doc hub + advanced UI kit for Apple (HIG + Liquid Glass), “Tailwind-like” for Apple: design tokens, utility modifiers, principled components.
- **Current state:**
  - `references/` — canonical links (HIG, Adopting Liquid Glass, Applying Liquid Glass to custom views).
  - `docs/` — full Markdown of Adopting + Applying Liquid Glass, HIG summary + link.
  - `modernization/` — adoption checklist and migration notes for existing apps.
  - `ui-kit/` — Swift package `AppleGlass`: convenience modifiers (`glassEffect()`, `glassEffect(cornerRadius:)`, `glassEffect(tint:interactive:)`) that wrap system SwiftUI APIs; placeholder `Components/GlassButton.swift`. Requires SDK with Liquid Glass (e.g. iOS 26+).
- **Audience:** Developers and designers building or modernizing Apple UIs who want one place for docs + a reusable kit.

**GlassForge** (separate repo, e.g. `/Users/bm/GlassForge`):

- **Goal:** iOS modernization intelligence engine — analyze a repo, emit a deterministic JSON artifact (Swift/Obj-C, UIKit/SwiftUI, deprecated APIs, dependencies, layout signals, tests). No AI in the CLI; CI-friendly.
- **Current state:** CLI commands `analyze`, `report`, `version`; rules for deprecated APIs and dependencies. **Design readiness is proposed only** (`docs/proposal-design-readiness.md`): optional `design_readiness` section (icon assets, symbol usage, design_system_notes), not implemented.
- **Relation:** GlassForge *assesses* an app; apple-glass-doc *documents* and *implements* (docs + UI kit + modernization checklist).

**Apple’s Liquid Glass (external):**

- New material and design language (2026); HIG updated; Icon Composer, SF Symbols 7; SwiftUI APIs: `glassEffect(_:in:)`, `GlassEffectContainer`, `glassEffectUnion`, `glassEffectID`, etc. (iOS 26+).

### Open questions / decision axes

1. **Doc-first vs code-first:** Should the next investment be more docs (e.g. HIG deep-dives, design tokens spec) or more code (real components, design-token constants, examples app)?
2. **Single repo vs split:** Keep “docs + UI kit + modernization” in one repo, or split (e.g. docs-only repo vs separate AppleGlass package repo)?
3. **UI kit scope:** How “Tailwind-like” should it be? (a) Mainly convenience wrappers over system APIs, (b) full design-token system + many components, (c) reference implementation + copy-paste snippets instead of a package.
4. **GlassForge integration:** Should apple-glass-doc reference GlassForge only in text, or should GlassForge’s (future) design_readiness point to this repo’s docs/checklist? Should design rules live here or in GlassForge?
5. **Skills / AI guidance:** Add a Cursor (or Codex) project skill so the agent uses HIG + Liquid Glass docs and this repo’s structure when working here? Where should that skill live and what should it contain?
6. **Audience and delivery:** Primary use case: learning, building new UIs, or modernizing existing apps? That drives prioritization of docs vs checklist vs UI kit vs tooling (GlassForge).

### Constraints

- Liquid Glass APIs require iOS 26+ (or equivalent) SDK; not all users have it yet.
- User rules: git workflow, explicit commits (reason/decision/effect/purpose), proposal before implementation, technical detail and planning.
- Learning / pair-coding context: clarity and precision matter.

---

## 2. Prompt to paste into Claude (for approach guidance)

Copy the block below into a new conversation with Claude. Optionally attach or reference this file and the repo README so Claude has full context.

```
I need structured guidance on **which approach to take** for an Apple design / Liquid Glass ecosystem I’m building. I’ll give you context; then I want a concise recommendation with trade-offs and a suggested order of operations.

**Context (summary):**

- **apple-glass-doc** (repo): Design doc hub + “Tailwind-like” UI kit for Apple (HIG + Liquid Glass). Contains: canonical links, full Adopting/Applying Liquid Glass docs, HIG summary, modernization checklist and migration notes, and a Swift package “AppleGlass” with convenience modifiers and a placeholder component. Goal: single reference + reusable kit + modernization guidance.
- **GlassForge** (separate repo): CLI that analyzes iOS repos (Swift/Obj-C, UIKit/SwiftUI, deprecated APIs, deps) and emits a JSON artifact. Design readiness (Liquid Glass, icons, SF Symbols) is **proposed** in docs but not implemented. Relation: GlassForge assesses; apple-glass-doc documents and implements.
- **Liquid Glass:** Apple’s new material (2026); SwiftUI APIs (e.g. glassEffect, GlassEffectContainer) on iOS 26+.

**Open decisions I want your guidance on:**

1. **Doc-first vs code-first:** Should I invest next in more documentation (e.g. design tokens, HIG sections) or in more code (real components, token constants, example app)?
2. **Repo structure:** Keep one repo (docs + ui-kit + modernization) or split (e.g. docs-only vs separate package repo)? What are the trade-offs?
3. **UI kit scope:** How far should the “Tailwind for Apple” idea go: (a) thin wrappers over system APIs only, (b) full token system + many components, or (c) reference snippets / examples without a shipped package? Which fits “learning and pair-coding” best?
4. **GlassForge ↔ apple-glass-doc:** Should design_readiness (when implemented) point to this repo’s docs/checklist? Should design rules live in GlassForge or in apple-glass-doc?
5. **AI/skills:** Should I add a Cursor (or Codex) project skill so the agent consistently uses HIG + Liquid Glass + this repo’s structure? What should that skill contain and where should it live?
6. **Audience:** Primary use case is: [learning | building new UIs | modernizing existing apps]. How should that drive prioritization of docs vs checklist vs ui-kit vs GlassForge?

**What I want from you:**

- A short **recommended approach** (2–4 sentences) that fits the context above.
- **Trade-offs** for the main choices (e.g. doc-first vs code-first, one repo vs split).
- A **concrete order of operations** (3–7 steps) for the next phase, so I know what to do first.
- If relevant, a **one-paragraph** suggestion for the Cursor/Codex skill (purpose, triggers, key contents).

Assume I will follow git workflow and want explicit reasoning; no implementation yet, only guidance.
```

---

## 3. How to use this file

1. **Share context:** In the same conversation, you can say: “Full context is in the repo at `research/approach-guidance-context.md`” and paste the “Research context” section above (or the whole file) if the agent doesn’t have repo access.
2. **Customize the prompt:** Edit the prompt (e.g. fill in “[learning | building new UIs | modernizing existing apps]” with your actual primary use case).
3. **Attach files:** If Claude can read the workspace, attach or reference `README.md`, `references/links.md`, and `ui-kit/README.md` for extra precision.
4. **Iterate:** Use Claude’s answer to update this file (e.g. “Recommended approach” and “Order of operations” sections) so the next session has a clear record of the chosen direction.
