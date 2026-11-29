# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build and Run Commands

```bash
# Install dependencies
flutter pub get

# Run the app (debug mode)
flutter run

# Run on specific device
flutter run -d ios
flutter run -d android

# Build release
flutter build ios
flutter build apk

# Generate app icons (after modifying assets/icon/)
flutter pub run flutter_launcher_icons
```

## Architecture

Flutter app for practicing darts checkout combinations. The package name is `checout_trainer` (note the typo). Dark-only UI; iOS is the primary target (Android follows later). The iOS Xcode project is named `Checkout Trainer.xcodeproj`.

### Core

- **`lib/main.dart`**: Initializes all repositories (awaited) before `runApp`, then shows `MainShell` — three tabs (Train / Checkouts / Progress) in an `IndexedStack` with a custom tab bar. `/settings` is a pushed route.
- **`lib/helpers/checkout_rules.dart`**: Single source of truth for darts rules: dart values, double-out, bust (overshoot or leaving 1), max 3 darts, bogey numbers. Use `CheckoutRules.evaluate` / `isValidCheckout` — never sum scores by hand.
- **`lib/helpers/darts_checkouts.dart`**: Static map of the pro route for every finishable score 2–170. Notation: `T20` treble, `D16` double, `20` single, `Bull` (50, counts as double), `25` outer bull.
- **Repositories** (`ChangeNotifier` + `SharedPreferences`): `CustomCheckoutRepository` (user routes override defaults; `routeFor`, `allRoutes`), `SettingsRepository` (timer 0=off/15/30/45/60, round length, score range, dart filter, strict mode, daily goal, haptics), `StatisticsRepository` (per-checkout + daily stats, `weakScores`), `GamificationRepository` (points, ranks, daily streak, achievements).

### Pages

- **HomePage** (Train tab): rank card, daily goal with week strip, mode cards (Quick Round, Weak Spots, Endless).
- **TrainerPage**: takes a `TrainingMode`. No submit button — each dart is evaluated immediately; finishing or busting resolves the attempt. Shows remaining score per dart, timer ring (red + haptic ticks in the last 5 s), inline result panel with the pro route, auto-advance on correct. Rounds end in **SessionSummaryPage**.
- **CheckoutsPage**: searchable/filterable list; detail sheet with stats; `RouteEditorSheet` reuses `DartKeypad` and only saves valid checkouts.
- **ProgressPage**: rank + rank ladder, stat tiles, activity chart (fl_chart), mastery map of all scores, achievements.
- **SettingsPage**: grouped settings, support link, reset progress.

### UI building blocks

- `lib/theme/app_theme.dart`: `AppColors` (neon red = doubles, neon green = trebles, amber = points), `AppText` (Chivo, tabular figures for numbers).
- `lib/widgets/ui.dart`: `Pressable`, `SurfaceCard`, `PrimaryButton`, `Segmented`, `DartChip`/`DartRoute`, `StatTile`, `MaxWidth` (caps width on iPad).
- `lib/widgets/dart_keypad.dart`, `lib/widgets/rank_card.dart` (rank emblems in `assets/images/ranks/`).

### Localization

- Languages: en (template), nl, de, fr, es. Strings live in `lib/l10n/app_*.arb`; `flutter gen-l10n` (or any build, `generate: true`) writes `lib/l10n/app_localizations*.dart`. Add a key to every ARB file.
- Use `context.l10n.key` (from `lib/l10n/l10n.dart`). Model labels (modes, result kinds, mastery levels, ranks, achievements) are translated through helpers there, e.g. `l.modeTitle(mode)`, `l.mastery(level)`, `l.rankName(rank)`. Mastery levels stay English internally as keys.
- New languages must also be added to `CFBundleLocalizations` in `ios/Runner/Info.plist`.
- `showDonationLink` hides the Buy Me a Coffee link on iOS (App Store guideline 3.1.1).

### Tests

- `test/checkout_rules_test.dart`: rules + validates the full checkout table.
- `test/layout_test.dart`: renders every screen in every language at iPhone SE, iPhone 17 and iPad sizes with the real Chivo font and fails on overflow.
- `integration_test/store_screenshots_test.dart` + `tool/store_screenshots.py`: App Store screenshots. Seeds demo data, walks through the app and captures each `STORE_SHOT` marker with `simctl`. Run `python3 tool/store_screenshots.py <simulator-udid> <out-dir> [prefix]` (iPhone 6.9" → 1320x2868, iPad 13" → 2064x2752).
