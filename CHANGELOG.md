# Changelog

All notable changes to Rhythma are documented here.

This project follows the [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) format.

## [Unreleased]

### Added

- Added widget tests for the Cycle screen covering the calendar and localized labels, logging flow/mood/symptoms, saving to the backend, delete confirmation, and server error display (#128).

### Fixed

- The Cycle screen no longer enables Save Log / Delete Log when a day's log has every field cleared, and clearing a field no longer leaves an empty entry looking like saved data (#128).
### Fixed

- `/privacy/summary` now computes `totalRecords` from the category `recordCount` values it returns, so the header total agrees with the rows beneath it — including multi-message assistant conversations (#559).

## [2026-08-13]

### Added

- Added an Ayurvedic educational content layer (#436).
- Added assistant history scope support (#425).
- Added persistent token storage (#422).
- Added web prediction support (#424).

### Security

- Added web data privacy protections (#423).
- Added bot webhook security improvements (#421).
