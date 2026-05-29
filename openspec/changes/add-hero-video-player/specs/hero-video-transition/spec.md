## ADDED Requirements

### Requirement: Shared VideoPlayerController across Hero transition

The Hero video demo SHALL use a single `VideoPlayerController` instance for both the list thumbnail view and the detail full-screen view during navigation. The detail page MUST NOT create a new controller for the same asset.

#### Scenario: Continuous playback during push transition

- **WHEN** the user starts playback on the list page and taps the video to open the detail page
- **THEN** the same controller instance is passed to the detail page
- **AND** video playback continues without re-initialization during the Hero transition

#### Scenario: Playback position preserved after pop

- **WHEN** the user pops back from the detail page while the video is playing
- **THEN** the list page shows the video at the same playback position
- **AND** the playing or paused state matches what it was before pop

### Requirement: Local asset playback with video_player 2.11.1

The demo SHALL load and play the local asset `assets/video/king.mp4` using `video_player` version constraint `^2.11.1`.

#### Scenario: Asset registered and initialized

- **WHEN** the list page loads
- **THEN** the controller initializes from `assets/video/king.mp4`
- **AND** the asset path is declared under `flutter.assets` in `pubspec.yaml`

### Requirement: Hero-wrapped VideoPlayer with matching tag

Both list and detail views SHALL wrap the same `VideoPlayer` widget subtree in a `Hero` widget with an identical `heroTag`.

#### Scenario: Hero flight between list and detail

- **WHEN** navigating from list to detail
- **THEN** Flutter performs a Hero animation between the two `Hero` widgets sharing the same tag
- **AND** both heroes render `VideoPlayer` bound to the shared controller

### Requirement: Educational explanation of state preservation

The implementation SHALL include in-code comments or a short module-level doc explaining why playback state is preserved during frame (route) transitions.

#### Scenario: Developer reads the demo

- **WHEN** a developer opens the hero video demo source files
- **THEN** they can find an explanation that state is preserved because the `VideoPlayerController` outlives the route transition and is not disposed until the owning page is disposed

### Requirement: Self-contained demo module under lib

The feature SHALL live under `lib/` in a dedicated directory (e.g. `lib/hero_video/`) without modifying existing scroll_observe video modules.

#### Scenario: Isolated demo structure

- **WHEN** the project is browsed
- **THEN** list page, detail page, and shared widgets are grouped under the new directory
- **AND** existing `lib/scroll_observe/.../video_widget.dart` behavior is unchanged
