# Changelog

All notable changes to Rhythma are documented here.

This project follows the [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) format.

## [Unreleased]

### Added

- Added `GET /api/v1/report/pdf` (issue #228) to generate a downloadable six-month PDF health report with cycle summary table, MHS/CVI snapshot, symptom frequency bar chart, sleep/stress trend charts, and the canonical PDF disclaimer. Uses `reportlab`; emits `application/pdf` with an attachment filename.

## [2026-08-13]

### Added

- Added an Ayurvedic educational content layer (#436).
- Added assistant history scope support (#425).
- Added persistent token storage (#422).
- Added web prediction support (#424).

### Security

- Added web data privacy protections (#423).
- Added bot webhook security improvements (#421).
