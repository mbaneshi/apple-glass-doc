# Migration notes: Liquid Glass and design modernization

Practical pitfalls, testing, and performance guidance when modernizing an app for Liquid Glass.

---

## Reduce custom backgrounds

Custom backgrounds on controls and navigation (toolbars, tab bars, split views) can **overlay or conflict** with:

- Liquid Glass material
- Scroll edge effect (content obscuring under bars)

**Action:** Prefer removing custom backgrounds and letting the system control appearance for these elements. If you must keep a custom look, test that scroll edge behavior and translucency still work and that accessibility (Reduce Transparency) is respected.

---

## Use system components first

Standard SwiftUI/UIKit/AppKit components get Liquid Glass and behavior updates **for free** when you build with the latest SDK. Before building custom equivalents:

- Prefer `.buttonStyle(.glass)`, system tab bars, sidebars, split views, sheets, and popovers.
- Use standard controls (sliders, toggles, segmented controls) without hard-coded metrics.

Custom Liquid Glass (e.g. `glassEffect(_:in:)`, `GlassEffectContainer`) is for **custom** UI that can’t be expressed with system components.

---

## Test accessibility and display settings

Liquid Glass relies on translucency and motion. Users can change:

- **Liquid Glass look** (device settings)
- **Reduce Transparency**
- **Reduce Motion**

**Action:** Test your app with these enabled. Standard components adapt automatically; **custom** glass effects and animations may need fallbacks or simplified visuals. Ensure contrast and legibility remain sufficient.

---

## Avoid overusing Liquid Glass

Liquid Glass is meant to **focus attention on content**, not dominate the screen. Too many glass elements compete for attention and hurt clarity.

**Action:** Limit custom Liquid Glass to a small set of important controls or chrome. Prefer system components for the rest.

---

## Performance: containers and effect count

- **Too many** `GlassEffectContainer` instances or many views with `glassEffect` **outside** a container can hurt performance.
- **Action:** Group related glass views inside a single `GlassEffectContainer` with appropriate spacing so effects can blend and morph. Prefer one container per logical region (e.g. toolbar, floating actions) rather than one per button.
- See Apple’s [Explore UI animation hitches and the render loop](https://developer.apple.com/videos/play/tech-talks/10855/) and [Optimize SwiftUI performance with Instruments](https://developer.apple.com/videos/play/wwdc2025/306/).

---

## Morphing and transitions

For custom views that appear/disappear or move:

- Use **`glassEffectID(_:in:)`** with a stable **`Namespace`** so SwiftUI can morph shapes correctly.
- Use **`GlassEffectTransition`** (e.g. `matchedGeometry` vs `materialize`) as appropriate for distance and layout.
- Keep **spacing** between glass views and the container’s spacing consistent so morphing behavior is predictable.

Details: [Applying Liquid Glass to custom views](../docs/applying-liquid-glass-views.md).

---

## Platform and device limits

- **tvOS:** Liquid Glass effects are supported on Apple TV 4K (2nd generation) and newer; older devices keep the previous appearance. Adopt standard focus APIs so custom controls get the correct look when focused.
- **watchOS:** Changes are minimal; standard button and toolbar APIs are enough to pick up the new look.

---

## Relationship to GlassForge

[GlassForge](https://github.com/your-org/GlassForge) (or `/Users/bm/GlassForge`) produces a **technical** readiness artifact (Swift/Obj-C, UIKit/SwiftUI, deprecated APIs, dependencies). This folder and the [checklist](checklist.md) cover **design** and Liquid Glass adoption. Use both: GlassForge to see what to fix in the codebase, this repo to decide how to adopt the new UI paradigm.
