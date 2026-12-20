# Flutter Fight Club

Choose where to defend and where to attack, then press **GO**. Each fighter starts with five lives. Losing the last life together ends the fight in a draw. The last result and win, loss and draw counts are saved locally.

## Android debug build

Open this directory in Android Studio with the Flutter plugin. Use Flutter 3.50.3 stable, the Android SDK (API 35 and 36) and JDK 17. No API keys are required.

```sh
flutter pub get --enforce-lockfile
flutter analyze
flutter test
flutter build apk --debug
```

The APK is written to `build/app/outputs/flutter-apk/app-debug.apk`. GitHub Actions runs the same checks and uploads the APK as `fight-club-debug`.

## Revision notes

The [original iOS screenshots](docs/screenshots/) are from commit `95b9a7d`. The game, assets and lesson tests are from commit `6bbaa4b`, which includes the earlier gameplay work. The Android package remains `ru.skillbranch.flutter_fight_club`. Flutter 3.50.3 supplied the missing Gradle and iOS runner files. Check the generated iOS bundle identifier and signing team in Xcode before deploying to a device. iOS requires a separate build on macOS.

The app uses the bundled Press Start 2P font and reads the existing shared preferences keys. The menu reloads the result after returning from a fight. Tests cover navigation, the statistics screen, all three outcomes and attempts to play without choosing actions.
