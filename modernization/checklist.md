# Liquid Glass adoption checklist

Derived from [Adopting Liquid Glass](../docs/adopting-liquid-glass.md). Use this to systematically modernize an existing app.

---

## 1. Visual refresh

- [ ] Build with latest Xcode and run on latest OS; confirm system components (bars, sheets, popovers, controls) show Liquid Glass.
- [ ] Audit **custom backgrounds** in split views, tab bars, toolbars; remove or reduce so system Liquid Glass and scroll edge effects can show.
- [ ] Test with **accessibility settings**: reduced transparency, reduced motion; ensure custom elements remain usable.
- [ ] **Avoid overusing** Liquid Glass on custom controls; limit to key functional elements.

---

## 2. App icons

- [ ] Reimagine icon for Liquid Glass: simplified, layered, solid/semi-transparent shapes; let the system apply masking and effects.
- [ ] Use **Icon Composer** (Xcode / [Apple Design Resources](https://developer.apple.com/design/resources/)) to compose and preview layers.
- [ ] Preview against updated **icon grids** (rounded rect iOS/iPadOS/macOS, circular watchOS); center content to avoid clipping.

---

## 3. Controls

- [ ] Prefer **standard controls**; avoid hard-coded layout metrics so shapes/sizes update with the OS.
- [ ] Use **system colors** or custom colors with light/dark and increased-contrast variants for controls and navigation.
- [ ] Avoid crowding/overlapping Liquid Glass controls; use standard spacing.
- [ ] If content scrolls under **custom bars**, register views for **scroll edge effect** (SwiftUI/UIKit/AppKit APIs).
- [ ] Use **standard button styles** (e.g. SwiftUI `.buttonStyle(.glass)`) instead of custom Liquid Glass buttons where possible.

---

## 4. Navigation

- [ ] Establish clear **hierarchy**: content layer vs navigation layer (tab bar, sidebar).
- [ ] Consider **tab bar → sidebar** adaptation where appropriate (SwiftUI/UIKit APIs).
- [ ] Use **split views** for sidebar + inspector layouts.
- [ ] Audit **safe areas** next to sidebars and inspectors.
- [ ] Use **background extension** under sidebars/inspectors where appropriate.
- [ ] Decide **tab bar minimize on scroll** (e.g. `.tabBarMinimizeBehavior(.onScrollDown)`).

---

## 5. Menus and toolbars

- [ ] Use **standard selectors** for Cut/Copy/Paste etc. so system can add icons.
- [ ] **Match** top-level menu actions to swipe actions for the same items.
- [ ] **Group** toolbar items by action type; use fixed spacers via system APIs.
- [ ] Prefer **standard icons** for common actions; provide **accessibility labels** for every icon.
- [ ] When hiding items, **hide the toolbar item** itself, not only the view inside it.

---

## 6. Windows and modals

- [ ] Support **arbitrary window sizes**; use split views for fluid column resizing.
- [ ] Use **layout guides and safe areas** so window controls and title bar align with content.
- [ ] Check **sheet corners** and content peeking; remove **custom visual effect views** in popovers/sheets.
- [ ] **Action sheets**: set source view/item so they originate from the triggering element.

---

## 7. Organization and layout

- [ ] Use **title-style capitalization** for list/table/form section headers (not all caps).
- [ ] Prefer **grouped form style** (SwiftUI) for updated layout metrics and corner radius.

---

## 8. Search

- [ ] Follow platform **search** conventions; test **keyboard** behavior when activating search.
- [ ] Use **semantic search tab** (e.g. `Tab(role: .search)` / `UISearchTab`) so search tab is at trailing end.

---

## 9. Platform considerations

- [ ] **watchOS**: adopt standard button styles and toolbar APIs.
- [ ] **tvOS**: adopt standard focus APIs for Liquid Glass on focus; note Apple TV 4K (2nd gen)+ for effects.
- [ ] **Custom Liquid Glass**: combine effects in a **GlassEffectContainer** (or equivalent) for performance; see [migration-notes.md](migration-notes.md) and [Applying Liquid Glass to custom views](../docs/applying-liquid-glass-views.md).

---

## 10. Final

- [ ] **Performance test** across target platforms.
- [ ] If shipping on latest SDK but preserving old look on older SDK builds, set the appropriate **Info key** as documented by Apple.
