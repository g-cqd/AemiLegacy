# AemiLegacy (WIP)

Legacy app-tier compatibility products extracted out of [`g-cqd/Aemi`](https://github.com/g-cqd/Aemi) so modern
libraries and tools (`Aemi*`, `AnalyzerKit`, `arcleak`, `deadwood`, `dolly`, `fcheck`, `litmus`, `swift-search`,
`Ask`, `Sunset`, `swift-ci`) depend only on the lean Foundation-free runtime/kernel stack.

## Products

- `Aemi` (legacy umbrella re-exporting `AemiCore`, `AemiUI`, `Loggable`, and deprecated `InternedStrings`)
- `AemiCore` (`Identifier`, `Projection`/`Snapshot`, `DependantTask`, `Throttler`, `TaskProvider`, collection/Combine helpers)
- `AemiUI` (SwiftUI helpers, checkboxes, haptics, modifiers, presentation)
- `Loggable` (`@Loggable` macro)
- `AemiTesting` (legacy async test helpers; modern repos use `AemiTestKit` from `g-cqd/Aemi`)

Used by older iOS apps (`Cami`, `Ful`, `Luce`, `Meelio`, `kyklos`) directly or via `Aemi-Studio/AemiSwift`,
`Aemi-Studio/AemiUI`, and `Aemi-Studio/AemiUtilities`.
