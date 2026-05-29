## ADDED Requirements

### Requirement: Hero three-tree analysis document

The project SHALL provide a markdown document that explains how Flutter Hero uses the Widget, Element, and RenderObject trees during route transitions, with references to framework source code in `heroes.dart`.

#### Scenario: Document covers all three trees

- **WHEN** a developer opens the analysis document
- **THEN** they find dedicated sections for Widget tree, Element tree, and RenderObject tree behavior during Hero flight
- **AND** each section references at least one concrete API or class from `heroes.dart` (e.g. `_HeroState`, `_allHeroesFor`, `_HeroFlight`, `OverlayEntry`)

#### Scenario: Document describes push transition phases

- **WHEN** the document describes a Navigator push with matching Hero tags
- **THEN** it explains the sequence: Hero discovery via Element traversal, placeholder via Widget rebuild, bounds from RenderBox, flying layer via OverlayEntry, and cleanup via endFlight
- **AND** it includes a phase diagram or numbered timeline

### Requirement: Cross-reference with hero_video demo

The analysis document SHALL map framework Hero behavior to this project's demo modules (`HeroVideoPlayer`, `HeroVideoMiddlePage`, `HeroVideoFloatingOverlay`, shared `VideoPlayerController`).

#### Scenario: Demo mapping table

- **WHEN** a developer reads the demo cross-reference section
- **THEN** they can see which demo component corresponds to which Hero / Overlay mechanism
- **AND** they can understand why `VideoPlayerController` must live outside Hero while Hero only animates layout

### Requirement: Document location and discoverability

The analysis document SHALL live under `lib/hero_video/docs/` and be linked from at least one module-level comment in the hero_video package.

#### Scenario: Developer discovers the document

- **WHEN** a developer browses `lib/hero_video/` source files
- **THEN** they can find a comment pointing to `hero_three_trees_analysis.md`
