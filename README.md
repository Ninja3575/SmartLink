# flutter_application_2

Simple steps to set up and run this Flutter app on Windows, Android, iOS, and Web.

## Prerequisites

- Flutter SDK installed (Stable channel recommended). See Flutter docs.
- Git installed (optional but recommended).
- Platform toolchains as needed:
  - Windows Desktop: Visual Studio with Desktop development with C++ workload.
  - Android: Android Studio + SDK + AVD/emulator or a physical device with USB debugging.
  - iOS: Xcode on macOS (cannot build/run iOS from Windows).
  - Web: A modern browser (Chrome recommended).

## 1) Clone or open the project

If you already have the folder, open it in your IDE. Otherwise:

```bash
git clone <your-repo-url>
cd flutter_application_2
```

## 2) Verify Flutter setup

```bash
flutter --version
flutter doctor -v
```
Ensure there are no critical issues for the platforms you intend to run.

## 3) Install dependencies

```bash
flutter pub get
```

## 4) Enable desired platforms (one-time)

These are usually enabled by default in recent Flutter versions, but you can ensure:

```bash
flutter config --enable-windows-desktop
flutter config --enable-web
```

## 5) Run the app

List available devices/targets:

```bash
flutter devices
```

Run on a specific target:

- Windows Desktop:
  ```bash
  flutter run -d windows
  ```
- Web (Chrome):
  ```bash
  flutter run -d chrome
  ```
- Android (emulator or device):
  ```bash
  flutter run -d android
  ```
- iOS (on macOS with Xcode):
  ```bash
  flutter run -d ios
  ```

If you have only one connected device, you can simply run:

```bash
flutter run
```

## 6) Build release (optional)

- Windows:
  ```bash
  flutter build windows
  ```
- Web:
  ```bash
  flutter build web
  ```
- Android APK:
  ```bash
  flutter build apk --release
  ```
- iOS (on macOS):
  ```bash
  flutter build ios --release
  ```

## Firebase (optional)

If this app uses Firebase, set up configs before running on each platform:

- Android: place `google-services.json` in `android/app/` and add the Gradle plugin per Firebase docs.
- iOS: add `GoogleService-Info.plist` to `ios/Runner/` and configure Xcode settings.
- Web: add Firebase config snippet to `web/index.html` or initialize in Dart before `runApp`.

Refer to Firebase Flutter setup guide for detailed steps.

## Troubleshooting

- If command chaining fails in PowerShell, run commands on separate lines.
- For Android license issues:
  ```bash
  flutter doctor --android-licenses
  ```
- If the project path contains spaces (e.g., `folder 3`), Flutter supports it; quoting the path in scripts may help.
- If no devices are found, ensure an Android emulator is running or a device is connected, or use `-d windows`/`-d chrome`.

## Helpful Links

- Flutter docs: https://docs.flutter.dev/
- Setup by platform: https://docs.flutter.dev/get-started/install
- Firebase for Flutter: https://firebase.google.com/docs/flutter/setup
