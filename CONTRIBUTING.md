# Contributing

Contributions to **minimo (photo)** are welcome: bug reports, fixes, translations, documentation, and small features.

## Before changing code

1. Check [existing issues](https://github.com/minimo-pro/minimo_photo/issues).
2. For a bug, describe how to reproduce it, expected behavior, actual behavior, device, and OS version.
3. For a large feature, open an issue first so the approach can be discussed before implementation.

## Local setup

Android release builds use JDK 21 for the Gradle daemon. Android Lint calls
`List.removeLast()` during release checks. If Gradle cannot find JDK 21,
set `org.gradle.java.installations.paths` in `~/.gradle/gradle.properties`
to your JDK 21 home directory.

Install [Flutter](https://docs.flutter.dev/get-started/install), then run:

```sh
git clone https://github.com/minimo-pro/minimo_photo.git
cd minimo_photo
flutter pub get
flutter run
```

## Making a change

- Keep the change focused. Do not mix unrelated fixes in one pull request.
- Follow the existing project structure and Dart style.
- Update all 13 `lib/l10n/intl_*.arb` files and run `flutter gen-l10n` when changing user-facing text.
- Do not edit files under `lib/generated/` by hand.
- Add or update tests when behavior changes.

Before opening a pull request, run:

```sh
dart format .
flutter analyze
flutter test
```

Open a pull request with a short explanation of what changed and how it was tested. Add screenshots for visible UI changes.

By contributing, you agree to follow the [Code of Conduct](CODE_OF_CONDUCT.md).
