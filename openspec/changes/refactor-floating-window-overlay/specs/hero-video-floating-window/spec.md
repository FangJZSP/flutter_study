## MODIFIED Requirements

### Requirement: Draggable in-app floating video window

The middle page SHALL display a draggable floating video window that renders `VideoPlayer` bound to the shared `VideoPlayerController`. The floating window MUST be rendered via Flutter `Overlay` / `OverlayEntry`, not as a child of the middle page body `Stack`.

#### Scenario: Enter floating mode from middle page

- **WHEN** the user taps the control to minimize video on the middle page
- **THEN** an `OverlayEntry` is inserted into the nearest `Overlay`
- **AND** the in-page video area hides while the floating window appears
- **AND** video playback continues without re-initialization

#### Scenario: Drag floating window within safe bounds

- **WHEN** the user drags the floating window
- **THEN** the overlay entry position updates within the visible safe area
- **AND** playback is not interrupted

#### Scenario: Close and reopen floating window

- **WHEN** the user closes the floating window and later reopens it
- **THEN** the overlay entry is removed on close and re-inserted on reopen
- **AND** the floating window reappears at a default or last position
- **AND** playback position and play/pause state are preserved

#### Scenario: Overlay cleaned up on page dispose

- **WHEN** the middle page is disposed
- **THEN** any active overlay entry is removed
- **AND** no orphaned overlay entry remains in the widget tree

### Requirement: Middle page scrollable content behind floating window

The middle page SHALL provide scrollable placeholder content so the user can browse while the floating window remains visible. The scrollable content MUST NOT be wrapped in a `Stack` solely to host the floating window.

#### Scenario: Scroll content with floating window active

- **WHEN** the floating window is visible and the user scrolls the middle page content
- **THEN** the list content scrolls normally in the page body
- **AND** the overlay floating window stays on top and remains draggable
