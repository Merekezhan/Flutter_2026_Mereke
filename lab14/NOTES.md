
# Practice 14 — Technical Notes

## 1. Identity and Version

Application ID: kz.mereke.users

Initial version: 1.0.0+1
Release version: 1.0.1+2

In version 1.0.1+2:

- 1.0.1 is the version name displayed to users.
- 2 is the build number used for application updates.

The build number must increase for every new store upload.

Gradle reads versionCode and versionName from Flutter
instead of using hard-coded values.

## 2. Signing Key

A personal upload keystore was generated using keytool.

- Alias: upload
- Algorithm: RSA
- Key size: 2048 bits
- Validity: 10000 days
- Organization: KBTU

The keystore is stored outside the project repository.

The following files are excluded from Git:

- *.jks
- *.keystore
- android/key.properties
- env/*.local.json

If another person obtains the private signing key and
application ID, they may be able to sign unauthorized
updates accepted by compatible installations.

Play App Signing separates the upload key from the
application signing key managed by Google Play.

If a secret is accidentally committed, it must be removed
from Git history and the affected credentials replaced.

Example history cleanup commands:

git filter-repo --path android/key.properties --invert-paths

git push --force-with-lease origin main

These commands were not required for this project.

## 3. Signature Verification

Tool: Android apksigner

Result:

Verifies
APK Signature Scheme v2: true
Number of signers: 1
Key algorithm: RSA
Key size: 2048 bits

Certificate SHA-256:

d4b92fce361cad82d1743817cdfc55172a8af3d436346dc72f258c26303be1a5

The release APK is signed with the personal certificate,
not the Android debug certificate.

keytool -printcert -jarfile did not recognize the APK
because it does not have a v1 JAR signature.
Verification was completed successfully using apksigner.

## 4. Environments

The Env class contains all fromEnvironment declarations.

- Local: jsonplaceholder.typicode.com
- Production: jsonplaceholder.typicode.com
- Staging: example.invalid
- Fake mode: FakeUserRepository

The environment is selected at build time with
--dart-define or --dart-define-from-file.

String.fromEnvironment cannot change values at runtime.

The developer host selector uses SharedPreferences
and is available only in debug mode through kDebugMode.

This prevents production users from changing the API host
through the developer settings.

## 5. Obfuscation and Symbols

The release APK was built with:

- --release
- --split-per-abi
- --obfuscate
- --split-debug-info

Obfuscation makes compiled Dart identifiers harder
to understand.

An obfuscated crash report may contain unreadable
function and class names.

The symbol files allow developers to restore readable
stack traces.

Example:

flutter symbolize -i crash.txt -d releases/1.0.1+2/symbols/app.android-arm64.symbols

Symbols must match the exact application build.

## 6. Build Size Comparison

Debug APK: 152.10 MB
Universal Release APK: 48.74 MB
ARM64 Release APK: 16.38 MB
ARM32 Release APK: 13.68 MB
x86-64 Release APK: 17.74 MB
Android App Bundle: 47.91 MB

The ARM64 release APK is approximately 89.2% smaller
than the debug APK.

## 7. Problems and Solutions

Problem: Widget test timeout.

Solution: Advanced the widget test clock using
tester.pump() before awaiting the delayed repository.

Problem: Incorrect keystore password.

Solution: Corrected the signing configuration.

Problem: JAVA_HOME was not configured.

Solution: Configured JAVA_HOME and PATH to use
the Android Studio JDK.

Problem: Insufficient disk space during debug build.

Solution: Removed old generated build directories
and successfully rebuilt the debug APK.

## 8. Final Results

- Flutter analyze: No issues found
- Flutter test: 10/10 passed
- Signed Release APK: successful
- Split APK build: successful
- Debug APK: successful
- Android App Bundle: successful
- Symbol files: archived
- Signature verification: successful
