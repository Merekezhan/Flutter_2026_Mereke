
# Practice 15 — Interview Day

Student: Mereke Zhandarbek
Course: Mobile Development
University: KBTU

## Level 3 — Junior Flutter Interview Questions

Each answer follows the three-sentence format:
Definition, project implementation, deeper explanation.

This question bank is based on semester practices.
The exact lecture question bank has not been supplied.

### 1. What is Flutter?

Flutter is a cross-platform UI framework for building applications from a single codebase.
In lab14/lib/main.dart, I use Flutter to create the Users application.
Flutter renders its own widget-based interface using its rendering engine.

### 2. What is Dart?

Dart is the programming language used to develop Flutter applications.
I use Dart throughout lab14/lib/, including models, repositories and screens.
Dart supports sound null safety and asynchronous programming.

### 3. What is a Widget?

A widget is an immutable description of a part of the user interface.
In lab14/lib/features/users/users_screen.dart, widgets build the users list and its different states.
Flutter updates the widget tree when application state changes.

### 4. What is the difference between StatelessWidget and StatefulWidget?

A StatelessWidget has no mutable State object, while a StatefulWidget has a separate State object.
I use StatelessWidget in users_screen.dart and StatefulWidget in settings_screen.dart.
A StatefulWidget can rebuild its interface when setState is called.

### 5. What is BuildContext?

BuildContext represents a widget's location in the widget tree.
In lab14/lib/features/users/users_screen.dart, I use context to access Provider and Navigator.
The location of the context determines which inherited dependencies are accessible.

### 6. What are Future and async/await?

A Future represents the result of an asynchronous operation.
In lab14/lib/core/api/api_client.dart, I use async and await for HTTP requests.
Await suspends the current asynchronous function without blocking the main isolate.

### 7. What is a REST API?

A REST API provides access to resources using HTTP requests.
In lab14/lib/features/users/user_repository.dart, I retrieve users from JSONPlaceholder.
HTTP methods and status codes describe operations and their results.

### 8. What is state management?

State management controls application data and how interface updates are triggered.
In lab14/lib/features/users/users_model.dart, I manage loading, errors, filtering and user data.
Separating state from widgets improves maintainability and testability.

### 9. What is ChangeNotifier?

ChangeNotifier is a Flutter class that notifies registered listeners about state changes.
In users_model.dart, UsersModel extends ChangeNotifier and calls notifyListeners.
Listening widgets can rebuild when the model reports a change.

### 10. What is the difference between watch, read and select?

Watch subscribes to changes, read accesses a value without subscribing, and select subscribes to a selected part of the state.
In users_screen.dart, I use watch for UsersModel, while settings_screen.dart uses read to access dependencies.
Select can reduce unnecessary rebuilds when only one property matters.

### 11. What is the Repository Pattern?

The Repository Pattern separates data access from application logic.
In user_repository.dart, I define a UserRepository interface and an HTTP implementation.
The interface allows different implementations to be substituted without changing the UI.

### 12. What is dependency injection?

Dependency injection supplies an object's dependencies from outside the object.
In users_model.dart, UsersModel receives a UserRepository through its constructor.
This makes it possible to replace a real repository with a fake during testing.

### 13. How do you handle API errors?

API error handling converts network and server failures into meaningful application states.
In api_client.dart and api_exception.dart, I map HTTP errors and connection failures to typed exceptions.
UsersModel catches these exceptions and allows the interface to display an error with Retry.

### 14. What is the difference between int and double in JSON parsing?

Int represents whole numbers, while double represents floating-point numbers.
In lab14/lib/features/users/user.dart, I convert JSON fields into typed Dart model properties.
For numeric fields accepting either representation, using num followed by toDouble avoids unsafe direct double casts.

### 15. What is null safety?

Null safety distinguishes nullable values from non-nullable values.
In users_model.dart, I use ApiException? because the application may not have an error.
The compiler helps prevent accidental access to null values.

### 16. What is SharedPreferences?

SharedPreferences stores small persistent settings as key-value pairs.
In settings_screen.dart and main.dart, I save and restore the developer API host.
It is suitable for preferences but should not be treated as encrypted secret storage.

### 17. What is the difference between unit and widget tests?

Unit tests check individual logic, while widget tests check Flutter interface behavior.
In lab14/test/features/users/, I test models, repositories and the offline Retry screen.
Widget tests use a controlled environment where time can be advanced with tester.pump.

### 18. What is a fake repository?

A fake repository returns controlled test data instead of accessing a real server.
In lab14/lib/features/users/fake_user_repository.dart, I provide two local users and configurable failures.
Fakes make tests deterministic and allow offline demonstrations.

### 19. What is the difference between debug and release mode?

Debug mode supports development and debugging, while release mode is optimized for distribution.
In lab14/lib/features/settings/about_screen.dart, I display the current build mode.
The developer host selector is restricted to debug builds using kDebugMode.

### 20. How do you prepare a Flutter application for release?

Preparing a release includes versioning, signing, configuration and building optimized artifacts.
In lab14/pubspec.yaml and android/app/build.gradle.kts, I configure the version and Android signing.
I built a signed ARM64 APK with obfuscation, archived its symbols and published GitHub Release v1.0.1.

## Level 5 — Three Interview Stories

### Story 1 — A Bug in Five Beats

Symptom:
During Practice 14, one widget test did not finish
and timed out after ten minutes.

Wrong first approach:
I initially awaited the model's loading operation directly
inside the widget test, expecting the delayed operation
to complete normally.

What found it:
Inspecting the test and FakeUserRepository revealed
a delayed Future running under the widget test's
controlled clock.

The fix:
I started the loading operation, advanced virtual time
with tester.pump and then awaited its completion.
After the changes, all ten tests passed.

The habit:
I now pay attention to asynchronous operations,
timers and virtual time when writing widget tests.

### Story 2 — A Design Decision

I chose Provider and ChangeNotifier to manage
the state of the Users application.

The alternative was to manage loading, errors
and user data directly inside screens using setState.

That approach would have mixed business logic
with the user interface and made the logic
more difficult to test independently.

With Provider, UsersModel manages the state,
while widgets observe the model and display
the appropriate interface.

The repository interface also allows the same
model to work with real API data or fake data.

This separation makes the project easier
to maintain, extend and test.

### Story 3 — What I Would Do Differently

If I started the Users application again,
I would implement the repository interface and
fake repository earlier in the development process.

I would test loading, error, empty and data states
before connecting the application to the real API.

This would allow me to develop the interface
without depending on network availability.

I would also prepare release configuration
and signing requirements earlier.

During Practice 14, signing configuration and
limited disk space caused additional build problems.

Preparing these requirements in advance
would make the final release process smoother.

## Interview Rehearsal

- Pair interview: pending.
- Questions exceeding 40 seconds: to be recorded.
- Five recorded answers: pending.
- Lecture question bank comparison: pending.
- Timed story presentation: pending.
