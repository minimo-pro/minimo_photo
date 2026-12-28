## [Unreleased]

## [1.2.2]

### Added

* Tap the info icon next to the file size to learn why cropping or editing a photo can change its size.

### Changed

* Update `flutter_image_compress` to 2.5.2. The Android plugin now uses built-in Kotlin for compatibility with Android Gradle Plugin 9.

## [1.2.1]

### Changed

* Update `rate_my_app` to 3.0.0 and `path_provider` to 2.1.7. Refresh transitive dependencies, including the Android photo picker and image processing libraries.

## [1.2.0]

### Added

* Set a size limit in MB per photo. minimo adjusts quality and dimensions automatically and skips photos already within the limit.
* Remember the quality preset and EXIF setting across sessions and shared imports.

### Fixed

* Show the correct photo count and time remaining in Russian for numbers such as 21 and 101.
* Run Gradle on JDK 21 to prevent Android Lint from crashing during release builds.

### Changed

* Clarify that copying the capture date and gallery metadata depends on availability. Update the Minimo album description.
* Migrate all 13 languages from `intl_utils` to Flutter’s built-in `gen-l10n` generator.

## [1.1.6]

### Changed

* Maintenance update. Updated Flutter dependencies and Android build tools.

## [1.1.5]

### Added

* On iOS, send photos to minimo from the Share menu’s actions list with **Compress with minimo**. Open minimo to compress the imported photos.

## [1.1.4]

### Changed

* Prefill feedback and bug-report emails with space for a message, the application name, OS version, device model, app version and build number.
* Remove the What's New button from the About screen.

## [1.1.3]

### Added

* After seven successful compression runs, the results screen can show a one-time invitation to star minimo on GitHub.

## [1.1.2]

### Added

* Add a report-a-bug button on the About screen that opens a prefilled email.

## [1.1.1]

### Changed

* Move the update dialog to upgrader 14 and the standalone Material and Cupertino libraries, so it uses the app theme and localization.
* Show website and contact links as labeled buttons on the About screen.

## [1.1.0]

### Added

* Show Android import/compression progress with a percentage, photo count and Cancel action in system notifications; request notification permission on Android 13+. Related: [#11](https://github.com/minimo-pro/minimo_photo/issues/11), [#17](https://github.com/minimo-pro/minimo_photo/issues/17).
* Background photo compression on supported iOS and Android devices. Related: [#10](https://github.com/minimo-pro/minimo_photo/issues/10), [#11](https://github.com/minimo-pro/minimo_photo/issues/11).
* Add a hand-drawn Threads icon linking to [@khlebobul](https://www.threads.com/@khlebobul) from About.
* Background imports from the gallery and Files, with progress and cancellation. [#17](https://github.com/minimo-pro/minimo_photo/issues/17).

Background runtime depends on the OS. Recovery after relaunch is not included.

### Changed

* Refresh onboarding with animated video cards, staggered fade-and-rise transitions, swipe-linked progress segments, and trailing icons on Next and Get started. Reduced motion keeps components static.

### Fixed

* Mark portrait screen hardware as optional so Google Play does not exclude devices without portrait support.
* Settle Android import cancellation even when a provider blocks file reads, and finish queued commands for stopped background operations.
* Keep update dialogs compatible with the app’s current Flutter localization setup.

## [1.0.8]

### Added

* Share your compressed-photo count and space saved as text from the statistics screen through the system share sheet. [#14](https://github.com/minimo-pro/minimo_photo/issues/14).

### Changed

* Replace `in_app_review` with `rate_my_app` for app rating prompts. [#16](https://github.com/minimo-pro/minimo_photo/issues/16).
* Enable Android Gradle Plugin's built-in Kotlin support (`android.builtInKotlin=true`).

## [1.0.7]

### Fixed

* Fix interrupted batch saving when replacing original photos on iOS: trust the successful Photos transaction instead of fetching the newly created photo again, and preserve its favorite status in the same transaction.

## [1.0.6]

### Fixed

* Save compressed photos when replacing originals on iOS even if some originals are unavailable; report deletion and metadata warnings when both occur.

### Improved

* Increase the contrast of secondary text in the light theme.

## [1.0.5]

### Added

* Suggest minimo (video) after successful photo compressions in a dismissible top card, with its own prompt counter and three-month cooldown.

### Changed

* Match the video app's confirmation dialog when leaving with unsaved compressed photos or photos still loading.

## [1.0.4]

### Added

* Add an optional setting to remove location from compressed photos while keeping other supported metadata. [#5](https://github.com/minimo-pro/minimo_photo/issues/5).

### Fixed

* Let iOS users choose to save a compressed copy, then confirm deletion of the original.
* Show language names in lowercase in Settings.
* Keep three-digit photo counts on one line inside the selection badge.

## [1.0.3]

### Added

* Use minimo in 13 languages, with a language picker in Settings

## [1.0.2]

### Added

* Adjust photo quality and maximum dimension with sliders in advanced mode
* Show a reminder to keep the app open while compressing photos
* Select more photos at once from the gallery or files

## [1.0.1]

### Added

* Share minimo with friends from the about screen

### Improved

* Save compressed photos as new gallery items more reliably

## [1.0.0]

### Added

* Initial release
