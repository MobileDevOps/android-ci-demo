# Changelog

All notable changes to this project will be documented in this file.

The format follows [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

### Added

- GitHub Actions workflow
- Lint and unit tests in all CI configurations
- Dependabot configuration, issue forms, support and changelog files
- Checksum verification of the Gradle distribution

### Changed

- Build image `mobiledevops/android-sdk-image:37.0.0` with a fixed tag in all CI configurations
- Android Gradle Plugin 9.5.3 and Gradle 9.9.4
- `compileSdk` 37.2, `targetSdk` 37 and Build Tools 37.0.0
- `minSdk` 36
- Gradle Kotlin DSL and version catalog
- Material 3 theme and edge-to-edge layout
- CircleCI checks out the code over HTTPS, without a deploy key
- Docker build runs natively on arm64 machines

### Removed

- Travis CI configuration
- IDE settings in `.idea`
