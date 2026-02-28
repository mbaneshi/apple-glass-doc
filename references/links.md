# Canonical Apple design & Liquid Glass links

Single source of truth for the doc set this repo is built around.

## Primary links

| Link | Purpose | Relationship |
|------|--------|--------------|
| [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/) | Official design system and patterns across Apple platforms. Base for all UI decisions. | **HIG** — design foundation |
| [Human Interface Guidelines (alt)](https://developer.apple.com/design/human-interface-guidelines/) | Same as above; alternate path. | Same as above |
| [Adopting Liquid Glass](https://developer.apple.com/documentation/TechnologyOverviews/adopting-liquid-glass) | How to bring the new material to your app: visual refresh, controls, navigation, menus, windows, layout, search, platform considerations. | **Adoption strategy** — what to change and how |
| [Applying Liquid Glass to custom views](https://developer.apple.com/documentation/SwiftUI/Applying-Liquid-Glass-to-custom-views) | SwiftUI: `glassEffect(_:in:)`, `GlassEffectContainer`, `glassEffectUnion`, `glassEffectID`, morphing transitions, performance. | **Implementation** — SwiftUI APIs for custom views |

## How they fit together

1. **HIG** — Defines materials, controls, navigation, accessibility; Liquid Glass is the new material layer.
2. **Adopting Liquid Glass** — High-level checklist (icons, controls, nav, menus, toolbars, windows, layout, search) and platform notes.
3. **Applying Liquid Glass to custom views** — Concrete SwiftUI modifiers and containers for custom components; use after standard components where you need custom glass.

This repo mirrors and distills (2) and (3) in [docs/](docs/); (1) is summarized with a link in [docs/human-interface-guidelines/README.md](docs/human-interface-guidelines/README.md).
