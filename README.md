# Apple Glass Doc

**Design documentation hub and advanced UI kit for Apple platforms** — built around [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/), **Liquid Glass**, and the new UI paradigm shift. Think *Tailwind for the web*: design tokens, utility-style modifiers, and principled components — but for Apple (SwiftUI, UIKit, AppKit), adopting HIG and Liquid Glass.

## Purpose

- **Bring Apple’s design docs here** — canonical links and distilled content (Adopting Liquid Glass, Applying Liquid Glass to custom views, HIG summary) so this repo is the single reference.
- **Build an advanced UI kit** — SwiftUI-first components and modifiers that apply Liquid Glass, HIG spacing/typography, and consistent patterns so you can ship modern Apple UI without reinventing it.
- **Modernize existing apps** — checklists and migration notes so other codebases can adopt the new paradigm systematically.

## Relationship to GlassForge

[**GlassForge**](https://github.com/your-org/GlassForge) (or local `/Users/bm/GlassForge`) is an **iOS modernization intelligence engine**: it analyzes repos (Swift/Obj-C, UIKit/SwiftUI, deprecated APIs, dependencies) and emits a deterministic readiness artifact. **apple-glass-doc** is complementary:

| GlassForge | apple-glass-doc |
|------------|-----------------|
| Analyzes existing apps | Docs + UI kit + migration guidance |
| CLI: `glassforge analyze`, `report` | Library: Swift package + Markdown docs |
| Design readiness (proposed) | Full Liquid Glass + HIG reference and components |

Use GlassForge to *assess* an app; use this repo to *learn* and *implement* Liquid Glass and to *build* or *modernize* UIs.

## Repository structure

| Path | Contents |
|------|----------|
| [references/](references/) | Canonical Apple doc links and one-line descriptions |
| [docs/](docs/) | Brought-in content: Adopting Liquid Glass, Applying Liquid Glass to custom views, HIG summary |
| [ui-kit/](ui-kit/) | Swift package: Liquid Glass effects, components (Tailwind-like utilities + design principles) |
| [modernization/](modernization/) | Adoption checklist and migration notes for existing apps |

## Quick start

1. **Reference only:** Read [references/links.md](references/links.md) and [docs/](docs/).
2. **Use the UI kit:** Add the Swift package from `ui-kit/` to your app (see [ui-kit/README.md](ui-kit/README.md)).
3. **Modernize an app:** Follow [modernization/checklist.md](modernization/checklist.md) and [modernization/migration-notes.md](modernization/migration-notes.md).

## Requirements (UI kit)

- Xcode with latest SDK (Liquid Glass APIs)
- Swift 5.9+
- iOS 26+ / macOS 15+ (or as required by Liquid Glass availability)

## License

Documentation content derived from Apple’s docs retains Apple’s copyright; see individual docs. Code in `ui-kit/` as specified by the project.
