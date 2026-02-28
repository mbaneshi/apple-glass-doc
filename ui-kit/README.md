# Apple Glass UI Kit

SwiftUI-first **UI kit** for Apple platforms that applies [Liquid Glass](https://developer.apple.com/documentation/TechnologyOverviews/adopting-liquid-glass), [HIG](https://developer.apple.com/design/human-interface-guidelines/) spacing/typography, and consistent design principles — similar in spirit to *Tailwind for the web*: design tokens, utility-style modifiers, and principled components for Apple.

## Scope

- **Liquid Glass** — Wrappers and conveniences around `glassEffect(_:in:)`, `GlassEffectContainer`, `glassEffectUnion`, `glassEffectID`, and transitions (see [Applying Liquid Glass to custom views](../../docs/applying-liquid-glass-views.md)).
- **Components** — Buttons, cards, bars, and other building blocks that use Liquid Glass and HIG-aligned metrics by default.
- **Design principles** — Prefer system components first; use this kit for custom UI that should still follow Apple’s new paradigm.

## Requirements

- **Xcode** with the latest SDK that provides Liquid Glass APIs. Liquid Glass (e.g. `glassEffect`, `GlassEffectContainer`, `Glass`) is available in **iOS 26+** and corresponding macOS/tvOS/watchOS versions. If the package does not build, ensure you are using a toolchain that includes these APIs.
- **Swift 5.9+**

## Structure

```
ui-kit/
├── Package.swift
├── README.md (this file)
└── Sources/
    └── AppleGlass/
        ├── GlassEffects.swift   # Glass modifiers and container helpers
        └── Components/          # Reusable UI components (buttons, cards, etc.)
```

## Adding to your app

### Swift Package Manager

1. In Xcode: **File → Add Package Dependencies** (or add to `Package.swift`).
2. Use the local path or repo URL for this package; add the library target `AppleGlass` to your app target.

### Example

```swift
import SwiftUI
import AppleGlass

struct MyView: View {
    var body: some View {
        GlassEffectContainer(spacing: 20) {
            HStack(spacing: 20) {
                Text("Hello")
                    .padding()
                    .glassEffect()
                Text("Glass")
                    .padding()
                    .glassEffect(.regular.tint(.orange).interactive())
            }
        }
    }
}
```

For full API details and patterns, see the root [docs/](../../docs/) and [references/links.md](../../references/links.md).

## Relationship to GlassForge

[GlassForge](https://github.com/your-org/GlassForge) analyzes existing iOS repos for modernization readiness. This UI kit is for **building or modernizing** the UI itself. Use GlassForge to assess; use AppleGlass to implement.
