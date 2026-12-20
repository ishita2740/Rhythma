# Changelog

All notable changes to Rhythma are documented here.

This project follows the [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) format.

## [Unreleased]

### Fixed

- Added a shared web locale registry (`web/src/i18n/registry.ts`) used by both i18next and the locale parity tests, and completed translations for every registered web locale (`as`, `gu`, `kn`, `ks`, `mai`, `ml`, `ne`, `or`, `sat`, `sd`, `ur`) so no registered language ships missing keys or English placeholders (issue #558).

## [2026-08-13]

### Added

- Added an Ayurvedic educational content layer (#436).
- Added assistant history scope support (#425).
- Added persistent token storage (#422).
- Added web prediction support (#424).

### Security

- Added web data privacy protections (#423).
- Added bot webhook security improvements (#421).
