# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [unreleased]

### Changed

-   Credited MihkelMK for the Hyprcursor work in the README
-   Rewrote the store listing in `pling.txt` for this fork

## [2026.12.29] - 28 December 2026

### Added

-   Hyprland support with vector Hyprcursor files, in the same theme folders
-   `install.sh` to install or uninstall the themes for one user or the whole system
-   Setup instructions for Hyprland, niri, Biri and Umbriel
-   `all-resize` cursor name
-   Animated banner and previews in the README

### Removed

-   `build.sh` and the packaging scripts. The release workflow now does this itself

## [2026.12.28] - 28 December 2026

### Fixed

-   Off-centre hotspot on the Windows Move cursor
-   Truncated horizontal resize cursor alias on Linux
-   License text missing from the theme archives
-   Wrong config paths, uninstall commands and Gray outline color in the README

### Changed

-   Links and theme metadata now point to this fork

### Removed

-   Unused right-handed config handling in `build.sh`
-   `FUNDING.yml`

## [2026.12.26] - 26 December 2026

First release of the [niruxx/notwaita-cursor](https://github.com/niruxx/notwaita-cursor) fork.

### Added

-   Arch, Fedora and Ubuntu packages
-   LICENSE file
-   Instructions for changing the watch spinner color

### Fixed

-   Missing shadow on the grabbing cursor
-   Windows cursor names that put cursors in the wrong slots
-   Build continuing after a failed step

### Changed

-   Updated and pinned build dependencies
-   Clearer Windows install instructions

## [v1.0.0-alpha1] - 11 June 2024

### Added

-   Initial release 🎊
-   Logo and badges
-   CI/CD Pipelines

[unreleased]: https://github.com/niruxx/notwaita-cursor/compare/2026.12.29...main
[2026.12.29]: https://github.com/niruxx/notwaita-cursor/compare/2026.12.28...2026.12.29
[2026.12.28]: https://github.com/niruxx/notwaita-cursor/compare/2026.12.26...2026.12.28
[2026.12.26]: https://github.com/niruxx/notwaita-cursor/compare/v1.0.0-alpha1...2026.12.26
[v1.0.0-alpha1]: https://github.com/ful1e5/notwaita-cursor/tree/v1.0.0-alpha1
