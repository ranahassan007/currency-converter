# Currency Converter

<p align="center">
  <img src="docs/screenshots/app_icon.png" alt="Currency Converter app icon" width="120" />
</p>

<p align="center">
  <strong>Flutter Currency Converter</strong> — live FX rates with offline last-known rates.<br/>
  Built by <strong>RHproductions</strong> · <a href="mailto:ranahassan007@yahoo.com">ranahassan007@yahoo.com</a>
</p>

<p align="center">
  <img src="docs/screenshots/logo.png" alt="Currency Converter logo" width="420" />
</p>

---

## Overview

**Currency Converter** is an Android practice app made with **Flutter & Dart**. It fetches **live FX rates**, converts amounts between currencies, and keeps the **last rates available offline** when the network fails.

| Feature | Details |
|---|---|
| Live rates | Frankfurter API (no API key) |
| Offline | Last rates cached in SharedPreferences |
| Converter | Amount · From · To · Swap |
| UI states | Loading · Ready · Error |
| Pages | Converter · Settings · How to use · Benefits · About |
| Branding | Custom app icon, logo, native splash |

---

## Screenshots

### Splash & branding

<p align="center">
  <img src="docs/screenshots/splash.png" alt="Splash screen" width="260" />
</p>

| Logo | App icon |
|:---:|:---:|
| <img src="docs/screenshots/logo.png" alt="Logo" width="260" /> | <img src="docs/screenshots/app_icon.png" alt="App icon" width="160" /> |

---

## Tech stack

Flutter / Dart · Material 3 · `http` · `shared_preferences` · Frankfurter API

---

## Project structure

```text
lib/
  main.dart
  theme/app_theme.dart
  models/rate_bundle.dart
  services/rates_service.dart
  services/settings_service.dart
  screens/
    converter_screen.dart
    settings_screen.dart
    how_to_use_screen.dart
    benefits_screen.dart
    about_screen.dart
  widgets/
    app_drawer.dart
    brand_logo.dart
assets/branding/
docs/screenshots/
```

---

## Requirements

- Flutter SDK (stable)
- Android Studio
- Android device or emulator (USB debugging enabled for a physical phone)
- Internet connection for the first live API fetch

---

## Getting started

### 1. Open the project

```bash
cd currency_converter
flutter pub get
```

Android Studio → **File → Open** → select the folder with `pubspec.yaml`.

### 2. Run on emulator / phone

```bash
flutter devices
flutter run
```

### 3. If `flutter run` crashes on Windows (DartWorker)

```bash
flutter clean
flutter pub get
flutter build apk --debug
adb devices
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

### 4. Java / Gradle notes (Windows)

```bash
flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"
```

Configured for Gradle **9.5.0**, AGP **9.3.1**, `android.builtInKotlin=false`, `android.newDsl=false`.

See [`FIX_JAVA_GRADLE.md`](FIX_JAVA_GRADLE.md) and [`RUN_ON_OPPO.md`](RUN_ON_OPPO.md).

---

## How to use the app

1. Wait for live rates to load.
2. Enter an amount and pick From / To currencies.
3. Tap swap to reverse the pair.
4. Go offline — last saved rates still convert.
5. Pull down to refresh live rates.

---

## Developer

| | |
|---|---|
| Studio | **RHproductions** |
| Email | [ranahassan007@yahoo.com](mailto:ranahassan007@yahoo.com) |
| GitHub | [@ranahassan007](https://github.com/ranahassan007) |

---

## License

This project is provided for learning and portfolio practice.  
You may use and modify it for personal / educational work with credit to **RHproductions**.

---

<p align="center">
  Made with Flutter by <strong>RHproductions</strong>
</p>
