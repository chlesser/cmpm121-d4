# Changelog

This file records what changes from one release of the game to the next. It is
written for two groups: players who want to know what's new, and whoever works
on the game next and needs to see how it got here.

**Release rule:** to release version `X.Y.Z`, push a tag named `vX.Y.Z`. The tag
needs a matching `## X.Y.Z - YYYY-MM-DD` section below. The release workflow
refuses a tag without one, and that section becomes the GitHub Release notes.

New work goes under `## Unreleased` as it lands. When you cut a release, rename
that section to the new version heading and add a fresh `## Unreleased` above
it.

## Unreleased

## 0.1.4 - 2026-12-04

### Added
- Handling for repeat or held button presses.

### Changed
- Swapped moss out for snow.

## 0.1.3 - 2026-12-02

### Changed
- Made the score text much bigger to accomodate hard-of-seeing players.
- Updated design.md to better reflect changes.
- Updated readme.md to include pipeline commands.

## 0.1.2 - 2026-12-02

### Added

- Added text-based files to support multiple playable maps.
- Added three different levels: base, cross, and walls.
- Added randomized level selection when starting a new session.

### Fixed

- Fixed level file reading and parsing
- Fixed level_test to properly test level loading and parsing.
- Fixed stage rebuilding on death so newly selected maps display correctly.

## 0.1.1 - 2026-12-01

### Added
- Pipeline for publishing to itch, GIthub, and next releases

## 0.1.0 - 2026-12-01

### Added

- Food now appears around the arena, and a new piece shows up after you eat one.
- Biting food makes your dragon grow longer and raises your score.
- Getting hurt is now possible, and when it goes too far you reach a game-over
  state instead of playing forever.

### Changed

- The dragon has been changed to be chinese. It is not apparent whether this is
  a chinese dragon or not.
