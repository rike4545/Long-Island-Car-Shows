# CONTEXT

Short working state for the next session (person or AI). Read this first (there is no README yet; `CLAUDE.md` has the standing rules).
Keep it under ~40 lines. Update it at the end of every working session. This repo is public: keep this file technical — no credentials, business plans or private notes.

## Current focus
- Long Island car show directory, iOS plus Android in `android/`.

## Decisions locked
- Native ads are back alongside the 320x50 banner (owner decision, December 30, 2026). They load right after consent, a card shows only once its ad is ready, and an unused ad is replaced after 55 minutes (`NativeAds.swift`).
- Firebase Analytics on iOS (PR #10).
- Display name, category, version match the App Store (PR #11).

## Verify (run before calling anything done)
```bash
# Build (no signing)
xcodebuild -project "LongIslandCarShow.xcodeproj" -scheme "LongIslandCarShow" \
  -sdk iphonesimulator -destination "generic/platform=iOS Simulator" \
  CODE_SIGNING_ALLOWED=NO build
# Unit tests — pick a simulator id from: xcrun simctl list devices available | grep iPhone
xcodebuild -project "LongIslandCarShow.xcodeproj" -scheme "LongIslandCarShow" \
  -destination "platform=iOS Simulator,id=<UDID>" \
  CODE_SIGNING_ALLOWED=NO -only-testing:"LongIslandCarShowTests" test
# Android (android/)
cd android && ./gradlew testDebugUnitTest assembleDebug   # needs JDK 17 + Android SDK
```
Expected: `** BUILD SUCCEEDED **` and `** TEST SUCCEEDED **`. UI tests are not part of this check — say so rather than implying they passed. Simulator ads are Google test ads; production serving needs a release-like device build checked with Ad Inspector. Expected: `BUILD SUCCESSFUL`.

## Open questions / deferred
- PR #20 replaces PR #2 (AdMob native ads); the native ad preloading PR builds on #20.
- Open PRs #6 (Aikido: Android backup off) and #8 (Gradle deps).

## Pick up here
Review PR #20 and the native ad PR on top of it; #6 is ready for the owner to review.

_Last updated: 2026-12-06_
