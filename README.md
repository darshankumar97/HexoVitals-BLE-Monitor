# HexoVitals BLE Monitor

Modern Flutter BLE app to scan and connect to Hexoskin devices, then display live health/activity metrics (battery, heart rate, respiration, steps, activity, cadence).

## Suggested project name

`HexoVitals BLE Monitor`

This is a clean, product-style name you can use for portfolio/demo presentation.

## What this project does

- Scans nearby BLE devices and filters Hexoskin devices (`HX-` prefix).
- Lets you tap a discovered device to connect.
- Subscribes to BLE characteristics and updates UI in real time.
- Displays:
  - Battery (%)
  - Heart rate (BPM)
  - Respiration rate (Resp/min)
  - Step count
  - Activity (G)
  - Cadence (Steps/min)

## Tech stack

- Flutter
- `flutter_blue`
- `scoped_model`

## Project structure

- `lib/main.dart` - app entry point and theme wiring
- `lib/model/bluetooth.dart` - BLE scan/connect/notifications and metric parsing
- `lib/screens/scan_page.dart` - scan screen UI
- `lib/screens/device_page.dart` - connected device metrics UI
- `lib/widgets/carousel.dart` - discovered devices carousel
- `lib/util/constants.dart` - BLE service/characteristic UUID constants
- `lib/util/theme.dart` - app design theme

## Run the project (Windows)

### 1) Install prerequisites

- Install [Flutter SDK](https://docs.flutter.dev/get-started/install/windows)
- Install Android Studio (for SDK + emulator)
- (Optional) Install Git

### 2) Verify setup

Open terminal and run:

```bash
flutter doctor
```

Fix any issues shown by doctor before continuing.

### 3) Open project

```bash
cd C:\Users\GY\Downloads\flutter-bluetooth-master\flutter-bluetooth-master
```

### 4) Get dependencies

```bash
flutter pub get
```

### 5) Run on device/emulator

Check connected targets:

```bash
flutter devices
```

Run app:

```bash
flutter run
```

## Android BLE permissions notes

If BLE scan/connect does not work on newer Android versions, ensure required Bluetooth/location permissions are present and granted on device. This repo already includes Android config files, but runtime permissions and OS settings must also be enabled on phone/emulator.

## Full working flow docs

For complete internal working explanation, read:

- `PROJECT_WORKING_GUIDE.md`

## Acknowledgment

Originally inspired by the `flutter_blue` sample and Hexoskin BLE public service usage.
