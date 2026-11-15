# Native navigation fixes - 2026-11-15

Branch: `codex/mobile-qa-fixes-20261115` (review only, not a release).

## Compatibility boundary

This patch is based on the application's pinned SDK commit
`c851212ae9cde39e811348c9fe262707135733c2`.
The fetched SDK `main` is `5fe0f436017dff7862f70a478a9c9d713349a888`.
It is intentionally not merged: it changes 19 files, removes headless navigation
events and `setMuted`, changes platform dependencies and Android dependencies.
The application still consumes those headless APIs. Updating all SDK APIs is a
separate migration, not part of these fixes.

## Changes

- F1: request all waypoints on Android and iOS; reject a response with the wrong
  number of legs instead of silently dropping intermediate stops.
- F1: preserve remaining stops on reroute; assign iOS leg endpoints separately;
  advance intermediate iOS legs without emitting final arrival.
- F1: Android final arrival requires the last leg and at most 30 metres remaining;
  do not infer final arrival from a synthetic banner milestone.
- F4: local Vietnamese/English instructions use structured maneuvers and road
  names. Android synthesizes missing banner/voice instructions; iOS retains
  maneuver direction and road names, and uses the upcoming step for guidance.
- The route API does not accept the tested `language=vi` query; this patch does
  not add that query. Localization is applied locally.

## Verification and limitations

Standalone regression tests are in `test/native_navigation_formatter/`.
Run `bash test/native_navigation_formatter/run.sh` with Swift, Kotlin and Java
available. `SWIFTC`, `KOTLINC` and `JAVA` can override executable paths.
Application integration/build results are recorded in the companion app report.

Do not treat a successful build or formatter test as complete navigation
acceptance. Full multi-stop simulation through the intermediate stop to final
arrival, reroute acceptance and physical-device TTS still need verification.
The Android API 35 native GLES/SIGSEGV finding is not claimed fixed. No speculative
renderer or native binary upgrade is included. Do not merge this branch to
SDK main without reconciling its different API baseline.
