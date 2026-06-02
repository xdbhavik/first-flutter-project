# Flutter Project Learning Notes

These notes are based on the current workspace, Git history, diffs, project files, Android Gradle configuration, dependency files, and recent terminal command history for this project.

## Current State

- Modified: `first_project/lib/main.dart`
- Untracked: `first_project/lib/screens/home/home_screen.dart`
- Local commits:
  - `b3834b2 first commit`: generated Flutter project inside `first_project/`
  - `fa6b510 second commit`: replaced counter app with simple `MaterialApp > Scaffold`
- Remote:
  - `origin/main` points to `715176a Init commit`
  - Remote stores project files at repository root
  - Local history stores project files under `first_project/`
  - Remote URL uses SSH: `git@github.com:xdbhavik/first-flutter-project.git`

---

## Topic: Flutter Project Structure

### What Changed

You created a Flutter project with the normal folders:

```text
lib/
android/
ios/
web/
linux/
macos/
windows/
test/
pubspec.yaml
```

Locally, the Flutter app lives inside:

```text
flutterfirst/first_project/
```

But `origin/main` has the same project files at the repository root.

### What I Learned

A Flutter project has one app root. That root is where `pubspec.yaml` lives. Commands like `flutter run`, `flutter pub get`, and `flutter test` should usually be run from that folder.

### Why It Matters

If the Git repository root and Flutter project root are different, commands and GitHub layout can become confusing.

### Common Error

Running Flutter commands from the wrong folder:

```text
Error: No pubspec.yaml file found
```

### Quick Recall

- Flutter app root = folder with `pubspec.yaml`
- Your current app root is `first_project/`
- Remote layout differs from local layout

### Example From My Project

```text
local:  first_project/lib/main.dart
remote: lib/main.dart
```

Git detected these as renames when comparing local `HEAD` to `origin/main`.

---

## Topic: `main.dart` Entry Point

### What Changed

Initial generated app:

```dart
void main() {
  runApp(const MyApp());
}
```

Second commit simplified it:

```dart
void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepOrange,
          title: Text('Home'),
          centerTitle: true,
        ),
        body: Text("Hello World"),
      ),
    )
  );
}
```

Current workspace refactored back into a root widget:

```dart
void main() {
 runApp(const MyApp());
}
```

### What I Learned

`main()` is the starting point of a Dart program. `runApp()` attaches your root Flutter widget to the screen.

### Why It Matters

Every Flutter app needs a root widget. Usually that root widget returns `MaterialApp`, which configures app-wide behavior.

### Common Error

Forgetting parentheses or semicolons around `runApp()` and `MaterialApp`.

### Quick Recall

- `main()` starts the app
- `runApp()` displays the widget tree
- Root widget usually returns `MaterialApp`

### Example From My Project

```dart
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My First Fluttering App',
      debugShowCheckedModeBanner: false,
      home: HomeScreen()
    );
  }
}
```

---

## Topic: MaterialApp Configuration

### What Changed

You moved from a direct `MaterialApp` inside `main()` to a reusable `MyApp` widget.

You added:

```dart
title: 'My First Fluttering App',
theme: ThemeData(),
debugShowCheckedModeBanner: false,
home: HomeScreen()
```

### What I Learned

`MaterialApp` controls app-level configuration:

- app title
- theme
- debug banner
- first screen
- routes/navigation later

### Why It Matters

Real apps need a central place for app-wide setup. `MaterialApp` is that place.

### Common Error

Using `Scaffold` directly in `runApp()` works for tiny experiments, but you lose app-level config like routing, themes, localization, and navigation.

### Quick Recall

- `MaterialApp` = app shell
- `Scaffold` = screen shell
- `home` = first screen

### Example From My Project

```dart
return MaterialApp(
  title: 'My First Fluttering App',
  theme: ThemeData(),
  debugShowCheckedModeBanner: false,
  home: HomeScreen()
);
```

Small improvement:

```dart
home: const HomeScreen(),
```

because `HomeScreen` has a `const` constructor.

---

## Topic: Screens and File Organization

### What Changed

You created a new screen file:

```text
lib/screens/home/home_screen.dart
```

And imported it:

```dart
import 'package:first_project/screens/home/home_screen.dart';
```

### What I Learned

As apps grow, keeping every widget in `main.dart` becomes messy. A common beginner-friendly structure is:

```text
lib/
  main.dart
  screens/
    home/
      home_screen.dart
```

### Why It Matters

Separating screens makes your app easier to read, maintain, and expand.

### Common Error

Wrong import path:

```dart
import 'screens/home/home_screen.dart';
```

can work sometimes, but package imports are cleaner across larger apps:

```dart
import 'package:first_project/screens/home/home_screen.dart';
```

### Quick Recall

- `main.dart` starts app
- `screens/` stores pages
- package import uses project name from `pubspec.yaml`

### Example From My Project

```dart
import 'package:first_project/screens/home/home_screen.dart';
```

---

## Topic: StatefulWidget and `setState`

### What Changed

You added `HomeScreen` as a `StatefulWidget`:

```dart
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
```

Inside state:

```dart
String title = 'Home';

void changeTitle() {
  setState(() {
    title = 'Updated Title';
  });
}
```

### What I Learned

Use `StatefulWidget` when the UI changes after user interaction. `setState()` tells Flutter to rebuild the widget with updated values.

### Why It Matters

Without `setState()`, the variable may change in memory, but the screen will not update.

### Common Error

Changing the variable without calling `setState()`:

```dart
title = 'Updated Title';
```

The UI will not refresh.

### Quick Recall

- Variable changes need `setState`
- `StatefulWidget` owns changeable UI
- `build()` reruns after `setState`

### Example From My Project

```dart
ElevatedButton(
  onPressed: () {
    changeTitle();
    print(title);
  },
  child: Text('Button Title'),
)
```

---

## Topic: Widgets and Screen Layout

### What Changed

You used:

```dart
Scaffold(
  appBar: AppBar(...),
  body: ElevatedButton(...),
)
```

### What I Learned

`Scaffold` gives a standard Material screen layout:

- `appBar`
- `body`
- floating buttons
- drawers
- snackbars

### Why It Matters

Most Flutter screens start with `Scaffold`.

### Common Error

Putting widgets directly under `MaterialApp` without `Scaffold`, then wondering why there is no app bar or standard layout.

### Quick Recall

- `MaterialApp` wraps the whole app
- `Scaffold` builds one screen
- `AppBar` is usually inside `Scaffold`

### Example From My Project

```dart
return Scaffold(
  appBar: AppBar(
    title: Text(title),
    backgroundColor: Colors.blueGrey,
  ),
  body: ElevatedButton(
    onPressed: () {
      changeTitle();
      print(title);
    },
    child: Text('Button Title'),
  ),
);
```

---

## Topic: Navigation

### What Changed

You have not added navigation yet, but the current structure prepares for it.

```dart
home: HomeScreen()
```

### What I Learned

`home` sets the first screen. Later, navigation can be added with `Navigator.push()` or named routes.

### Why It Matters

Once there are multiple screens, `MaterialApp` becomes the place to configure routes.

### Common Error

Trying to navigate without a valid `BuildContext` from inside the widget tree.

### Quick Recall

- `home` = first page
- `Navigator.push` = open new page
- `Navigator.pop` = go back

### Example From My Project

Current:

```dart
home: HomeScreen()
```

Future pattern:

```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => const AnotherScreen()),
);
```

---

## Topic: Deleted Counter App Code

### What Changed

The second commit deleted most of Flutter's starter counter app:

- `MyHomePage`
- `_MyHomePageState`
- `_counter`
- `_incrementCounter`
- `FloatingActionButton`

### What I Learned

The default Flutter project is just a learning template. You can delete it and replace it with your own UI.

### Why It Matters

You learned the difference between generated sample code and your actual app code.

### Common Error

Deleting the counter UI but forgetting to update the generated test.

### Quick Recall

- Starter app is disposable
- Remove unused widgets when replacing UI
- Update tests after UI changes

### Example From My Project

Deleted:

```dart
int _counter = 0;

void _incrementCounter() {
  setState(() {
    _counter++;
  });
}
```

Added simpler UI:

```dart
body: Text("Hello World"),
```

---

## Topic: Widget Test Became Stale

### What Changed

The generated test still expects counter text and a plus icon:

```dart
expect(find.text('0'), findsOneWidget);
await tester.tap(find.byIcon(Icons.add));
expect(find.text('1'), findsOneWidget);
```

But your current app has a button that changes the app bar title.

### What I Learned

Tests must match the current UI. When UI changes, old tests can fail even if the app is correct.

### Why It Matters

Tests protect behavior, but stale tests create noise.

### Common Error

Leaving starter tests after deleting starter UI.

### Quick Recall

- Change UI, update tests
- Test what exists now
- Starter test expects counter app

### Example From My Project

`flutter test` failed with:

```text
Expected: exactly one matching candidate
Actual: Found 0 widgets with text "0"
```

A better test would look for:

```dart
expect(find.text('Home'), findsOneWidget);
await tester.tap(find.text('Button Title'));
await tester.pump();
expect(find.text('Updated Title'), findsOneWidget);
```

---

## Topic: `print` During Debugging

### What Changed

You added:

```dart
print(title);
```

### What I Learned

`print()` is okay while learning, but Flutter lint warns against it in production code.

### Why It Matters

Production apps should use logging tools instead of raw `print`.

### Common Error

Leaving `print()` statements in app code.

### Quick Recall

- `print` helps while learning
- Analyzer warns with `avoid_print`
- Remove or replace later

### Example From My Project

`flutter analyze` found:

```text
info - Don't invoke 'print' in production code
lib/screens/home/home_screen.dart:26:11 - avoid_print
```

---

## Topic: Dependencies and `pubspec.yaml`

### What Changed

Current dependencies are still starter-level:

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

`pubspec.lock` resolved:

```text
cupertino_icons 1.0.9
flutter_lints 6.0.0
```

### What I Learned

`pubspec.yaml` declares dependency ranges. `pubspec.lock` records the exact versions installed.

### Why It Matters

This makes builds repeatable across machines.

### Common Error

Editing `pubspec.yaml` but forgetting:

```bash
flutter pub get
```

### Quick Recall

- `pubspec.yaml` = what you want
- `pubspec.lock` = exact installed versions
- Run `flutter pub get` after dependency changes

### Example From My Project

No Firebase dependencies are currently present in this project.

---

## Topic: Firebase Setup

### What Changed

In this project: no Firebase setup is present yet.

No matches were found for:

- `firebase_core`
- `firebase_analytics`
- `firebase_auth`
- `cloud_firestore`
- `google-services`
- `flutterfire`

But your terminal history shows Firebase commands used in another Flutter project:

```bash
flutter pub add firebase_core
flutter pub add firebase_auth
flutter pub add cloud_firestore
flutter pub add firebase_analytics
dart pub global activate flutterfire_cli
flutterfire configure
```

### What I Learned

Firebase setup needs both Dart packages and platform config.

Usually:

1. Add packages.
2. Run `flutterfire configure`.
3. Initialize Firebase in `main.dart`.

### Why It Matters

Firebase packages alone are not enough. Native Android/iOS config is also required.

### Common Error

Using Firebase before initialization:

```text
[core/no-app] No Firebase App '[DEFAULT]' has been created
```

### Quick Recall

- Add `firebase_core`
- Run `flutterfire configure`
- Call `Firebase.initializeApp()`

### Example Future Code

```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
```

---

## Topic: Android Gradle Configuration

### What Changed

Your Android app uses Kotlin Gradle files:

```text
android/settings.gradle.kts
android/app/build.gradle.kts
```

Plugin versions:

```kotlin
id("com.android.application") version "9.0.1" apply false
id("org.jetbrains.kotlin.android") version "2.3.20" apply false
```

Gradle wrapper:

```properties
distributionUrl=https\://services.gradle.org/distributions/gradle-9.1.0-all.zip
```

Java/Kotlin target:

```kotlin
sourceCompatibility = JavaVersion.VERSION_17
targetCompatibility = JavaVersion.VERSION_17
jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
```

### What I Learned

Android builds depend on compatible versions of:

- Gradle
- Android Gradle Plugin
- Kotlin Gradle Plugin
- JDK

### Why It Matters

Version mismatches often cause Android build failures before Flutter code even runs.

### Common Error

Using the wrong Java version:

```text
Unsupported class file major version
```

or Gradle/plugin mismatch errors.

### Quick Recall

- This project targets Java 17
- Gradle wrapper is 9.1.0
- Kotlin target is JVM 17

### Example From My Project

```kotlin
compileOptions {
    sourceCompatibility = JavaVersion.VERSION_17
    targetCompatibility = JavaVersion.VERSION_17
}
```

---

## Topic: Git and GitHub Setup

### What Changed

Your remote uses SSH:

```text
origin git@github.com:xdbhavik/first-flutter-project.git
```

History shows both HTTPS and SSH usage:

```bash
git remote add origin https://github.com/xdbhavik/first-flutter-project.git
git remote add origin git@github.com:xdbhavik/first-flutter-project.git
ssh -T git@github.com
```

### What I Learned

HTTPS and SSH are two ways to connect Git to GitHub.

### Why It Matters

SSH avoids entering tokens repeatedly once keys are configured.

### Common Error

Wrong syntax:

```bash
git remote add git@github.com:xdbhavik/md_up_stuff.git
```

Correct:

```bash
git remote add origin git@github.com:xdbhavik/md_up_stuff.git
```

### Quick Recall

- HTTPS starts with `https://`
- SSH starts with `git@github.com:`
- Remote needs a name, usually `origin`

### Example From My Project

```bash
git remote -v
```

showed:

```text
origin git@github.com:xdbhavik/first-flutter-project.git
```

---

## Topic: Git LF/CRLF Warning

### What Changed

You encountered or learned about Git line-ending warnings related to LF and CRLF.

```text
LF   = Linux/macOS line endings: \n
CRLF = Windows line endings: \r\n
```

### What I Learned

Git can warn when line endings are converted between LF and CRLF. This usually happens on Windows because Windows traditionally uses CRLF, while Linux/macOS and many code tools use LF.

The warning is informational, not an error.

Line-ending behavior is controlled by:

```bash
git config core.autocrlf
```

and sometimes by a project-level `.gitattributes` file.

### Why It Matters

Consistent line endings prevent noisy diffs where Git thinks many lines changed even though the code content is the same.

Flutter projects generally work fine with LF files across all platforms.

### Common Error

Thinking the LF/CRLF warning means the commit failed. It usually does not. It is Git telling you it may normalize line endings when files are checked in or checked out.

### Quick Recall

- LF = `\n`
- CRLF = `\r\n`
- Warning is informational, not a Flutter error

### Example From My Project

If Git shows a warning like this:

```text
warning: in the working copy of 'file.dart', LF will be replaced by CRLF
```

it means Git is handling line-ending conversion according to your configuration.

---

# Mistakes I Encountered

## 1. Starter test was not updated

Why it happened: the counter app was deleted, but `test/widget_test.dart` still expects counter behavior.

How fixed: update the test to match `HomeScreen`.

Avoid next time: whenever you replace UI, run `flutter test`.

## 2. `print()` left in widget code

Why it happened: used for debugging button behavior.

How fixed: remove it or replace with a logger later.

Avoid next time: run `flutter analyze` before committing.

## 3. Local and remote project layout differ

Why it happened: Git was initialized/pushed from different folders at different times.

How fixed: choose one layout:

- app at repo root
- app inside `first_project/`

Avoid next time: run:

```bash
git rev-parse --show-toplevel
```

before committing or pushing.

## 4. Firebase commands appear in history, but Firebase is not in this project

Why it happened: commands were likely run in another project.

How fixed: for this project, add Firebase only when needed and verify `pubspec.yaml`.

Avoid next time: check current folder before package commands:

```bash
pwd
git status
```

## 5. Possible Java/Gradle confusion

Why it happened: terminal history shows repeated checks of Java, Gradle, and Gradle wrapper versions.

How fixed: use project wrapper from `android/`:

```bash
.\gradlew --version
```

Avoid next time: prefer wrapper over system Gradle.

---

# Commands I Learned

## `flutter create first_project`

Purpose: create a new Flutter app.

When to use it: when starting a new project.

Quick memory aid: create = new app skeleton.

## `flutter run`

Purpose: run the app on an emulator/device.

When to use it: during development.

Quick memory aid: run = launch app.

## `flutter devices`

Purpose: list connected devices.

When to use it: when Flutter cannot find your phone/emulator.

Quick memory aid: devices = where can I run?

## `flutter doctor`

Purpose: check Flutter setup.

When to use it: when builds fail or tools are missing.

Quick memory aid: doctor = diagnose environment.

## `flutter doctor -v`

Purpose: check Flutter setup with detailed output.

When to use it: when normal `flutter doctor` does not give enough detail.

Quick memory aid: verbose doctor = deeper diagnosis.

## `flutter clean`

Purpose: remove build artifacts.

When to use it: after strange build/cache errors.

Quick memory aid: clean = reset generated build output.

## `flutter pub get`

Purpose: install dependencies from `pubspec.yaml`.

When to use it: after editing dependencies.

Quick memory aid: pub get = fetch packages.

## `flutter pub add firebase_core`

Purpose: add Firebase Core package.

When to use it: before using any Firebase service.

Quick memory aid: core = Firebase foundation.

## `flutter pub add firebase_auth`

Purpose: add Firebase Authentication package.

When to use it: when adding login/signup.

Quick memory aid: auth = users.

## `flutter pub add cloud_firestore`

Purpose: add Cloud Firestore package.

When to use it: when storing app data in Firebase.

Quick memory aid: firestore = cloud database.

## `flutter pub add firebase_analytics`

Purpose: add Firebase Analytics package.

When to use it: when tracking app events.

Quick memory aid: analytics = user events.

## `flutter pub deps | findstr firebase`

Purpose: inspect installed Firebase dependency tree.

When to use it: to confirm Firebase packages are present.

Quick memory aid: deps = dependency map.

## `flutter analyze`

Purpose: run Dart/Flutter static analysis.

When to use it: before committing.

Quick memory aid: analyze = find code issues.

## `flutter test`

Purpose: run tests.

When to use it: after UI or logic changes.

Quick memory aid: test = verify behavior.

## `flutter build apk --debug`

Purpose: build a debug Android APK.

When to use it: when testing Android build output.

Quick memory aid: build apk = package Android app.

## `dart pub global activate flutterfire_cli`

Purpose: install FlutterFire CLI.

When to use it: before Firebase configuration.

Quick memory aid: activate = install CLI tool globally.

## `flutterfire configure`

Purpose: generate Firebase platform config.

When to use it: after creating Firebase project/apps.

Quick memory aid: configure = connect app to Firebase.

## `java --version`

Purpose: check Java runtime version.

When to use it: for Gradle/JDK issues.

Quick memory aid: Java runtime version.

## `javac --version`

Purpose: check Java compiler version.

When to use it: when Android builds complain about Java compilation.

Quick memory aid: Java compiler version.

## `gradle --version`

Purpose: check system Gradle version.

When to use it: when diagnosing Gradle setup.

Quick memory aid: global Gradle.

## `.\gradlew --version`

Purpose: check project Gradle wrapper version.

When to use it: inside the Android project.

Quick memory aid: wrapper beats system Gradle.

## `.\gradlew tasks`

Purpose: list available Gradle tasks.

When to use it: when exploring Android build tasks.

Quick memory aid: tasks = what Gradle can do.

## `.\gradlew clean`

Purpose: clean Android build outputs.

When to use it: after Android build/cache errors.

Quick memory aid: Gradle clean = Android reset.

## `git init`

Purpose: start a Git repository.

When to use it: once per repository.

Quick memory aid: init = begin tracking.

## `git status`

Purpose: see changed and untracked files.

When to use it: before adding, committing, or pushing.

Quick memory aid: status = what changed?

## `git add .`

Purpose: stage files for commit.

When to use it: before commit.

Quick memory aid: add = prepare snapshot.

## `git commit -m "message"`

Purpose: save staged changes.

When to use it: after meaningful progress.

Quick memory aid: commit = checkpoint.

## `git branch -M main`

Purpose: rename current branch to `main`.

When to use it: when setting the standard branch name.

Quick memory aid: branch move to main.

## `git remote add origin <url>`

Purpose: connect local repo to GitHub.

When to use it: once per remote.

Quick memory aid: origin = GitHub address.

## `git remote -v`

Purpose: show remote URLs.

When to use it: to check SSH vs HTTPS.

Quick memory aid: remote verify.

## `git push origin main`

Purpose: upload commits to GitHub.

When to use it: after local commits.

Quick memory aid: push = send.

## `git push -u origin main`

Purpose: upload commits and set upstream branch.

When to use it: first push for a branch.

Quick memory aid: `-u` remembers upstream.

## `git fetch origin`

Purpose: download remote history without merging.

When to use it: to inspect GitHub updates.

Quick memory aid: fetch = look, do not change.

## `git checkout -b main origin/main`

Purpose: create local branch from remote branch.

When to use it: when connecting to an existing remote branch.

Quick memory aid: checkout branch from remote.

## `git log --oneline --graph --decorate -5`

Purpose: view recent commit graph.

When to use it: to understand history.

Quick memory aid: log graph = timeline picture.

## `ssh -T git@github.com`

Purpose: test GitHub SSH login.

When to use it: after setting SSH keys.

Quick memory aid: SSH test.

## `ls ~/.ssh`

Purpose: list SSH key files.

When to use it: when checking whether SSH keys exist.

Quick memory aid: SSH folder.

## `Get-Content ~/.ssh/id_ed25519.pub`

Purpose: view your public SSH key.

When to use it: when adding the public key to GitHub.

Quick memory aid: public key is safe to copy.

---

# One-Page Revision Sheet

- Flutter app starts at `main()`.
- `runApp()` displays the root widget.
- `MaterialApp` configures the whole app.
- `Scaffold` creates one screen layout.
- `AppBar` belongs inside `Scaffold`.
- `home:` sets the first screen.
- Put bigger screens in `lib/screens/...`.
- Use `StatefulWidget` when UI changes.
- Use `setState()` to refresh UI after changing state.
- `pubspec.yaml` declares packages.
- `pubspec.lock` records exact installed package versions.
- Run `flutter pub get` after dependency changes.
- Run `flutter analyze` before committing.
- Run `flutter test` after changing UI.
- Starter tests must be updated when starter UI is deleted.
- `print()` is okay for learning but analyzer warns against it.
- Firebase is not configured in this project yet.
- Firebase setup usually needs `firebase_core`, `flutterfire configure`, and `Firebase.initializeApp()`.
- Android builds depend on Gradle, Android Gradle Plugin, Kotlin plugin, and Java.
- This project targets Java/JVM 17.
- Prefer `.\gradlew` over system `gradle`.
- Use `git status` before every commit.
- Use `git remote -v` to verify GitHub URL.
- SSH remote looks like `git@github.com:user/repo.git`.
- HTTPS remote looks like `https://github.com/user/repo.git`.
- Your local and remote histories currently differ in project folder layout.
