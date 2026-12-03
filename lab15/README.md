
# Users — a Flutter REST client

A Flutter mobile application for browsing and searching
users from a REST API, with error handling and offline
demo mode.

## Screenshots

| Users List | Offline State |
|---|---|
| ![Users](docs/list.png) | ![Offline](docs/offline.png) |

## Run it

Navigate to the application:

```bash
cd lab14
flutter pub get
```

Run without network access:

```bash
flutter run --dart-define=USE_FAKES=true
```

Run with the production configuration:

```bash
flutter run --dart-define-from-file=env/prod.json
```

## Download

[Users v1.0.1+2 — Android Release APK](https://github.com/Merekezhan/Flutter_2026_Mereke/releases/tag/v1.0.1)

Try it on your compatible Android phone!

## Architecture

- features/ — screens, ChangeNotifier and repositories.
- core/api/ — HTTP client, 10-second timeout and API exceptions.
- Repository interfaces — HTTP and fake implementations.
- SharedPreferences — persistent developer settings.
- Flutter test — 10 successful automated tests.

## Technical Results

| Metric | Result |
|---|---|
| Version | 1.0.1+2 |
| Flutter analyze | 0 issues |
| Flutter test | 10/10 passed |
| ARM64 APK | 16.38 MiB |
| Signing | RSA 2048, APK v2 |
| Release | v1.0.1 |

## Decisions

- Provider for state management.
- Repository pattern for separating data access from UI.
- Fake repository for testing without network access.
- Build-time environment configuration.
- Personal signing key excluded from Git.
- Split APK and obfuscation for release distribution.

## Team

| Area | Owner | Reviewer |
|---|---|---|
| Flutter development | Mereke Zhandarbek | Pending |
| API integration | Mereke Zhandarbek | Pending |
| Automated testing | Mereke Zhandarbek | Pending |
| Android release | Mereke Zhandarbek | Pending |

## Practice 15 — Interview Day

- GitHub portfolio
- Professional CV
- Interview questions
- Three live-coding warm-ups
- Three interview stories
