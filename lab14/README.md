
# Practice 14 — Ship It

## Users Application

Student: Mereke Zhandarbek
Course: Mobile Development
University: KBTU

## Overview

This project continues Practice 13 and prepares the Users
application for Android release and distribution.

## Application Information

- Application name: Users
- Application ID: kz.mereke.users
- Version: 1.0.1+2
- API: JSONPlaceholder
- Production host: jsonplaceholder.typicode.com

## Features

- Users list and search
- User details
- Offline error view and Retry
- Fake repository
- Local, staging and production environments
- Settings and About screen
- Debug-only API host selector
- Custom application icon and splash configuration
- Signed Android release
- Obfuscation and debug symbols

## Run Commands

Default environment:

```bash
flutter run
```

Fake repository:

```bash
flutter run --dart-define=USE_FAKES=true
```

Local environment:

```bash
flutter run --dart-define-from-file=env/local.json
```

Staging environment:

```bash
flutter run --dart-define-from-file=env/staging.json
```

Production release:

```bash
flutter build apk --release --dart-define-from-file=env/prod.json
```

## Release Build

```bash
flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols --dart-define-from-file=env/prod.json
```

Android App Bundle:

```bash
flutter build appbundle --release --dart-define-from-file=env/prod.json
```

## Build Results

| Artifact | Size |
|---|---:|
| Debug APK | 152.10 MB |
| Universal Release APK | 48.74 MB |
| ARM64 Release APK | 16.38 MB |
| ARM32 Release APK | 13.68 MB |
| x86-64 Release APK | 17.74 MB |
| Android App Bundle | 47.91 MB |

The ARM64 release is approximately 89.2% smaller
than the debug APK.

## Code Quality

- Flutter analyze: No issues found
- Flutter test: 10 tests passed

## Signing

The release APK is signed using a personal RSA 2048-bit
upload key.

Verification result:

- Verifies
- APK Signature Scheme v2: true
- Number of signers: 1
- Organization: KBTU

The keystore and key.properties are excluded from Git.

## Release Archive

The local release archive contains:

releases/1.0.1+2/
- app-arm64-v8a-release.apk
- symbols/app.android-arm.symbols
- symbols/app.android-arm64.symbols
- symbols/app.android-x64.symbols

## Pre-release Checklist

- [x] Unique application ID
- [x] Version updated to 1.0.1+2
- [x] Personal signing key created
- [x] Signing secrets ignored by Git
- [x] Release signature verified
- [x] Environment configuration implemented
- [x] About screen implemented
- [ ] App icon and splash verified on Android
- [ ] INTERNET permission verification
- [x] Flutter analyze passed
- [x] All 10 tests passed
- [x] Release APK, AAB and symbols generated
- [ ] Real Android phone testing
- [x] GitHub Release published (v1.0.1)

## Distribution

The ARM64 release APK is intended for installation
on compatible Android phones through GitHub Releases.

## Download

[Download Users v1.0.1+2](https://github.com/Merekezhan/Flutter_2026_Mereke/releases/tag/v1.0.1)

## GitHub Release

![GitHub Release](screens/screenshot_release_page.png)