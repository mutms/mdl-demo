# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.9.7] - 2026-12-14

### Changed

- Added recipes for recent releases
- Updated dependencies, htmx and Mailpit
- Faster site setups: the image also contains the MuTMS plugin repositories
- Works with mudev 0.5.1

## [0.9.6] - 2026-12-10

### Fixed

- Go download checksums in the image build.

## [0.9.5] - 2026-12-10

### Changed

- Switched to Go 1.27.5

## [0.9.4] - 2026-12-07

### Changed

- Added recipes for recent releases
- Debian updates

## [0.9.3] - 2026-11-19

### Changed

- Updated Debian and PHP packages

## [0.9.2] - 2026-11-17

### Changed

- The image contains a local Moodle mirror, for much smaller downloads and faster site setups
- Switched to Go 1.27.4
- Added latest Moodle and MuTMS releases

## [0.9.1] - 2026-10-31

### Added

- Additional files for use from CLI console on the Settings page, to upload and download files
- wget in the image, for use in the CLI console
- MDL_DEMO_EDITABLE_CODE=1 when creating a demo lets the CLI console edit Moodle and plugin code directly

### Changed

- The site also answers on http://127.0.0.1:8082 inside the container, for tools in the CLI console
- Claude Code needs at least 4 GB of memory, so on macOS create the demo with --memory 4g; claude-install warns when the container has less

### Fixed

- claude-install and mdl-repo-add wait while the console is busy, such as during a site install
- Plugins added from a local path no longer leave www-data's git objects in the root-owned code tree
- mdl-screenshot works with any site URL, and fails with a message instead of hanging

## [0.9.0] - 2026-10-30

### Added

- CLI console: a terminal in the browser as www-data, removable with MDL_DEMO_NO_CLI
- claude-install for Claude Code, Chromium, Node, Python and diagnostic tools, plus guidance for coding agents
- mdl-repo-add to add plugins from private repositories
- Update Debian Trixie button on the Settings page, for OS security fixes

### Changed

- www-data's home is now /home/www-data
- Reset and restore end the CLI console session
- PHP errors are always logged to php-errors.log in the dataroot, and so into backups, and never shown in pages

## [0.8.2] - 2026-10-24

### Security

- PHP 8.3.36 security update for arm64 images
- Disabled PHP session upload progress (CVE-2026-115560)

## [0.8.1] - 2026-10-23

### Changed

- Switched to Go 1.27.3 and golang.org/x/text 0.43.0
- Updated Debian packages, including the root certificate store: Debian removed the
  "emSign ECC Root CA - G3" and "Comodo AAA Services root" certificates
- PHP 8.3.36 security update on Intel/AMD (amd64); Apple silicon and ARM (arm64) images
  stay on PHP 8.3.35 until the PHP package repository publishes arm64 builds
- README explains how to update an existing demo

### Fixed

- Single-use login links could be used twice by two requests arriving at the same moment

## [0.8.0] - 2026-10-04

### Added

- Changelog on the Settings page

### Changes

- Added recipes for latest Moodle and MuTMS releases
- Removed the security advisory mark from the plugin lists
- Windows docs point to updated [MDL Demo app](https://github.com/mutms/mdl-demo-win)

## [0.7.4] - 2026-09-30

### Changes

- Updated references to MS WSL 3.0
- Windows docs point to the new [MDL Demo app](https://github.com/mutms/mdl-demo-app)

## [0.7.3] - 2026-09-29

### Added

- Added recipes for MuTMS 5.3dev

### Fixed

- Fixed recipe yaml schema links

## [0.7.2] - 2026-09-15

### Fixed

- Fixed error when upgrading Moodle 5.3dev

## [0.7.1] - 2026-09-13

### Added

- Includes recipes for latest Moodle and MuTMS releases 

## [0.7.0] - 2026-09-11

### Changed

- Live console updates via server-sent events instead of polling
- Page reloads only on process, site or code change
- Improved mdb backup format compatible with mpd vms
- Site recipe on the Settings page is visible by default

## [0.6.0] - 2026-09-05

### Added

- Plugin installer
- Full recipe updates
- CAMP plugin registry
- New logos and graphics
- Offline mode helper script
- Custom poster cards support
- Kill switches to disable features (`MDL_DEMO_NO_*`)
- New launcher option `--image`

### Changed

- Restore offers two choices only: keep the current code, or rebuild the backup's code

### Fixed

- Cron no longer runs during install, reset, plugin add, restore or backup
- Selecting text in a dialog field and releasing outside no longer closes the dialog

## [0.5.0] - 2026-09-05

### Added

- Settings page to update the plugin and recipe catalogues from git
- Installed plugins grouped by type with a per-plugin detail view
- Recommendations page of projects and companies the maintainer likes
- IOMAD demos in the installer
- Restore option to keep the current code and skip the download
- Moodle version shown on the demo site card
- Name a backup before creating it, with the default prefilled
- `MDL_DEMO_HIDE_PORT` to hide the port in the top bar for screen recordings

### Changed

- Sticky top bar with breadcrumb navigation and a live job-status indicator
- Unified dialogs and floating-label forms across the console
- Diagnostics and bug reporting moved onto the Settings page
- Launchers gained `gc`, `install` and `uninstall`

### Fixed

- Cron is no longer reported as a failed service before the first install
- A background reload no longer closes an open dialog

## [0.4.1] - 2026-09-02

### Changed

- Switched to Go 1.27.1
- Use `127.0.0.1` instead of `localhost`

## [0.4.0] - 2026-09-01

### Added

- Launchers accept `--open` to open the console in the browser after `create` or `start`

### Changed

- Removed the console password, setup form, login page, `MDL_DEMO_PASSWORD` and launcher `--password`
- `mdl-demo url` sets the site URL only; the console URL always comes from its port

### Security

- The console answers only to `localhost` and IP addresses to block DNS rebinding
- CSRF protection uses a SameSite=Strict double-submit cookie that survives console restarts

### Fixed

- Unreadable backup listings show an error instead of an empty list

## [0.3.0] - 2026-08-30

### Added

- Backup and restore of demo sites as portable .mdb files
- Backups page to create, download, upload and delete backups
- Restore into a different recipe, e.g. a 4.5 backup into a 5.3 site
- Backup files can be bundled in the container image
- Recipe overlay directory for custom recipes in the image
- Get-started dashboard with recipe and backup chooser when no site is installed
- Quick Tunnel status on the diagnostics page

### Changed

- Restore generates fresh passwords for all known demo accounts
- Outdated point releases are folded away in the recipe chooser
- Row actions use links and icons instead of buttons
- Site log badge shows the running activity
- Czech and German texts use en-dashes
- Web UI templates split into individual embedded files

### Security

- All services run with no_new_privs, so setuid binaries have no effect

### Fixed

- Logged-in IP addresses show the real visitor instead of 127.0.0.1
- Apache redirects no longer leak the internal port 8082 address
- Site language packs are installed by the Moodle installer

## [0.2.0] - 2026-08-29

### Added

- Quick Tunnel button that publishes the site on a trycloudflare.com URL with a QR code
- Single-use login links and QR codes for demo accounts
- Create user dialog with generated passwords and optional Manager or admin role
- Czech and German console translations, also installed as Moodle language packs
- Dark mode toggle in the header
- Built-in mail catcher (Mailpit) with a Mail card in the console
- Console restyled on vendored Pico CSS 2
- Setting for custom ports
- Setting for demo name
- Launcher scripts for macOS and Windows
- Support for development and testing in mpd

### Changed

- Redesigned developer docs and helper scripts
- Switched to Go 1.27.0
- Simplified directory structure
- Improved docs

### Fixed

- User credentials are masked

## [0.1.2] - 2026-08-19

### Changed

- Assemble the Moodle tree with `mudev clone --shallow` for faster installs
- Management UI visual improvements

### Fixed

- Removed default management password from README
- Fixed init system race conditions
- More reliable site reset command
- mudev binary is built with the correct version
- Redesigned log display area
- Fixed display issues when the container is rebuilt with the browser open

## [0.1.1] - 2026-08-18

### Fixed

- Fixed mudev compile error

## [0.1.0] - 2026-08-18

### Added

- First preview release
