# Testing

| Suite | Command | Where it runs |
| --- | --- | --- |
| HeyGendaKit unit tests (Swift Testing): contract fixtures, 32 discovery cases, rules, sync client rules, isolation, API client | `cd HeyGendaKit && swift test` | any Mac; CI `kit-tests` (macOS host) |
| HeyGendaKit on the iOS Simulator | `xcodebuild test -scheme HeyGendaKit-Package -destination 'platform=iOS Simulator,name=iPhone 16 Pro'` (in `HeyGendaKit`) | CI `kit-tests` |
| XCUITest, functional: four tabs and module switcher, quick add + complete + Undo, task detail (steps, file, tag), rich note in the shared editor, search, sign-in screen, Dynamic Type at Accessibility XL with Apple's accessibility audit | `xcodebuild test -project HeyGenda.xcodeproj -scheme HeyGenda -destination 'platform=iOS Simulator,name=iPhone 16 Pro' -skip-testing:HeyGendaUITests/HeyGendaUITests/testScreenshots` | CI `build-and-test` |
| XCUITest, screenshots (small and large iPhone, light and dark) | `scripts/screenshots.sh` | CI `screenshots` (push to main) |
| Two devices against the real backend devserver | see heygenda-macos [TESTING.md](https://github.com/alondrauno/heygenda-macos/blob/main/docs/TESTING.md#end-to-end-against-the-real-backend) | local; passed 2026-11-28 |

The development Mac has no Xcode, so the iOS build, the simulator tests and the iPhone screenshots were run only in CI;
their results are in the Actions run of each commit (artifact `ios-dev-build` holds the simulator app and the
`.xcresult`). Unit test results: 35 passed, 0 failed (local run 2026-11-29, macOS host).

Not covered yet: cross-client sync with Android/Windows and with the DEV deployment (see DELIVERY-NOTES), device
builds (no provisioning), mail (not available on Apple).
