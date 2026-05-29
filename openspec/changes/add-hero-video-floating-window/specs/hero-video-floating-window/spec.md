## ADDED Requirements

### Requirement: Draggable in-app floating video window

The middle page SHALL display a draggable floating video window that renders `VideoPlayer` bound to the shared `VideoPlayerController`.

#### Scenario: Enter floating mode from middle page

- **WHEN** the user taps the control to minimize video on the middle page
- **THEN** the in-page video area hides and a floating window appears
- **AND** video playback continues without re-initialization

#### Scenario: Drag floating window within safe bounds

- **WHEN** the user drags the floating window
- **THEN** the window position updates within the visible safe area
- **AND** playback is not interrupted

#### Scenario: Close and reopen floating window

- **WHEN** the user closes the floating window and later reopens it
- **THEN** the floating window reappears at a default or last position
- **AND** playback position and play/pause state are preserved

### Requirement: Middle page scrollable content behind floating window

The middle page SHALL provide scrollable placeholder content so the user can browse while the floating window remains visible.

#### Scenario: Scroll content with floating window active

- **WHEN** the floating window is visible and the user scrolls the middle page content
- **THEN** the list content scrolls normally
- **AND** the floating window stays on top and remains draggable

### Requirement: Navigate to detail from floating window

The middle page SHALL allow opening the detail page from the floating window using Hero transition with the shared controller.

#### Scenario: Tap floating window to open detail

- **WHEN** the user taps the floating video window to enter full screen
- **THEN** the app navigates to the detail page with Hero animation
- **AND** the same controller instance is passed to the detail page

#### Scenario: Return from detail to middle page

- **WHEN** the user pops from the detail page back to the middle page
- **THEN** playback position and state are preserved
- **AND** the floating or in-page video UI reflects the current playback state
