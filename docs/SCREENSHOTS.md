# Screenshots (iPhone)

Real captures of the running app on the iOS Simulator, taken by the XCUITest `testScreenshots`
(`XCUIScreen.main.screenshot()`, lossless PNG), not mockups.

- **Devices:** iPhone SE (3rd generation) (`small-…`, 750 × 1334 px) and iPhone 16 Pro Max (`large-…`,
  1320 × 2868 px). Status bar fixed to 09:41 with full battery and signal (`simctl status_bar`).
- **Data:** synthetic fixtures only (`HeyGendaKit/Sources/HeyGendaUI/Fixtures.swift`), fixed clock Monday 2026-11-23
  10:00 Europe/Berlin, Monday-first weeks, 24-hour time, English locale. No real data, credentials, debug overlays or
  error banners.
- **Files:** `docs/screenshots/iphone/{light,dark}/<device>-<screen>.png`; index with screen, theme, resolution,
  device, build commit and intended use: `docs/screenshots/iphone/INDEX.md`.
- **Screens:** My Day, Planned, Calendar, Lists, task detail with attachment and tags, contacts, search, Settings,
  Plan for me and the first-run welcome (`HEYGENDA_ONBOARDING=1`). The toolbar shows the two-tone wordmark; the welcome
  shows the bird (AL1-SPEC-0026). Not applicable on iPhone: Notes and Mail (desktop modules), Magic Lists (not
  implemented on Apple); shared lists need a signed-in account.

Regenerate with `scripts/screenshots.sh` (Xcode and XcodeGen needed). CI runs it on every push to `main` and commits
changed images with a `[skip ci]` commit by `github-actions[bot]`. The landing repository (heygenda-www) is not modified.

## App Store screenshots (prepared, not submitted)

No App Store or TestFlight release (D-024); nothing is uploaded. The `large-*` captures are 1320 × 2868 px, the
iPhone 6.9" display size App Store Connect accepts, so a future listing takes them as they are from
`docs/screenshots/iphone/{light,dark}/`: `large-my-day`, `large-planned`, `large-calendar`, `large-lists`,
`large-task-detail-attachment-tags`, `large-welcome`, `large-settings`. Before a release: recapture from the release
build without the DEV environment, review against spec §7.2 (no development-only UI) and let the owner submit.
