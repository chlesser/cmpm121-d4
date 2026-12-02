# Changelog

This file records what changes from one release of the game to the next. It is written for two groups: players who want to know what's new, and whoever works on the game next and needs to see how it got here.

**Release rule:** to release version `X.Y.Z`, push a tag named `vX.Y.Z`. The tag needs a matching `## X.Y.Z - YYYY-MM-DD` section below. The release workflow refuses a tag without one, and that section becomes the GitHub Release notes.

New work goes under `## Unreleased` as it lands. When you cut a release, rename that section to the new version heading and add a fresh `## Unreleased` above it.

## Unreleased

Nothing here yet.

## 0.1.0 - 2026-12-01

### Added
- Food now appears around the arena, and a new piece shows up after you eat one, so there is always something to chase.
- Biting food makes your dragon grow longer and raises your score.
- Getting hurt is now possible, and when it goes too far you reach a game-over state instead of playing forever.
- Your dragon's tail follows the head with careful timing, so it trails and sways naturally as you turn.

### Changed
- The dragon has been rebuilt from scratch as a lion-dance style dragon, with a more festive, flowing body.