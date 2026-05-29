## MODIFIED Requirements

### Requirement: Shared VideoPlayerController across Hero transition

The Hero video demo SHALL use a single `VideoPlayerController` instance across the list page, middle page (including floating window), and detail full-screen view during navigation. The middle page and detail page MUST NOT create a new controller for the same asset.

#### Scenario: Continuous playback through middle page

- **WHEN** the user navigates from the list page to the middle page and then to the detail page
- **THEN** the same controller instance is passed through each route
- **AND** video playback continues without re-initialization at each step

#### Scenario: Continuous playback during push transition to detail

- **WHEN** the user starts playback on the list page and opens the detail page via the middle page floating window
- **THEN** the same controller instance is passed to the detail page
- **AND** video playback continues without re-initialization during the Hero transition

#### Scenario: Playback position preserved after pop

- **WHEN** the user pops back from the detail page to the middle page, or from the middle page to the list page, while the video is playing
- **THEN** the previous page shows the video at the same playback position
- **AND** the playing or paused state matches what it was before pop

### Requirement: Hero-wrapped VideoPlayer with matching tag

The detail view and the floating window (or middle-page video source) SHALL wrap the `VideoPlayer` widget subtree in a `Hero` widget with an identical `heroTag` when transitioning to full screen.

#### Scenario: Hero flight from floating window to detail

- **WHEN** navigating from the middle page floating window to the detail page
- **THEN** Flutter performs a Hero animation between Hero widgets sharing the same tag
- **AND** both heroes render `VideoPlayer` bound to the shared controller

## ADDED Requirements

### Requirement: Three-step navigation flow

The demo navigation flow SHALL be list page → middle page → detail page. The list page MUST NOT push the detail page directly.

#### Scenario: List opens middle page

- **WHEN** the user taps the video card on the list page
- **THEN** the app navigates to the middle page with the shared controller
- **AND** the detail page is not opened directly
