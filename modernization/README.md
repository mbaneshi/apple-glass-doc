# Modernizing apps for Liquid Glass

This folder holds **checklists and migration notes** for bringing existing apps in line with Apple’s new UI paradigm (Liquid Glass, updated HIG, controls, navigation, and layout).

## Contents

| File | Purpose |
|------|---------|
| [checklist.md](checklist.md) | Step-by-step adoption checklist derived from [Adopting Liquid Glass](../docs/adopting-liquid-glass.md). |
| [migration-notes.md](migration-notes.md) | Common pitfalls, testing (accessibility, platforms), and performance tips. |

## How to use

1. Build your app with the latest Xcode and run on the latest OS to see the default Liquid Glass behavior on system components.
2. Work through [checklist.md](checklist.md) by area (visual refresh, icons, controls, navigation, etc.).
3. Use [migration-notes.md](migration-notes.md) for edge cases, accessibility, and performance.
4. For **custom views** (not just system components), see [Applying Liquid Glass to custom views](../docs/applying-liquid-glass-views.md) and the [ui-kit](../ui-kit/) Swift package.

## Complementary tooling

**[GlassForge](https://github.com/your-org/GlassForge)** (or `/Users/bm/GlassForge`) analyzes an iOS repo and emits a readiness artifact (Swift/Obj-C, UIKit/SwiftUI, deprecated APIs, dependencies). Use it to *assess* an app before or during modernization; use this folder to *plan and execute* design and Liquid Glass adoption.
