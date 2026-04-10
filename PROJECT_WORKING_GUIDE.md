# HexoVitals BLE Monitor - Complete Working Guide

## 1) Purpose

This Flutter app discovers nearby Hexoskin BLE devices, connects to one selected device, subscribes to BLE characteristic notifications, parses incoming byte data, and displays live health/activity metrics on screen.

## 2) High-level user flow

1. User opens app.
2. App checks Bluetooth adapter state.
3. User taps scan button.
4. App scans for BLE devices for 5 seconds.
5. App filters only devices whose advertised local name starts with `HX-`.
6. User taps a device card.
7. App connects to selected device and discovers services.
8. App enables notifications for target characteristics.
9. Incoming values are parsed and UI updates live.

## 3) Core architecture

- State management uses `scoped_model`.
- Single shared model class: `Bluetooth` in `lib/model/bluetooth.dart`.
- UI screens observe model changes via `ScopedModelDescendant`.
- Any metric update triggers `notifyListeners()`, which rebuilds the relevant widgets.

## 4) File-by-file responsibilities

### `lib/main.dart`

- App entry.
- Creates `Bluetooth()` model singleton.
- Wraps app in `ScopedModel<Bluetooth>`.
- Applies theme and launches `ScanPage`.

### `lib/model/bluetooth.dart`

Main BLE logic and app state:

- Bluetooth adapter state tracking (`init()`).
- Device scanning (`startScan()` / `stopScan()`).
- Device connection lifecycle (`connect()` / `disconnect()`).
- Service discovery and notification setup (`_setNotifications()`).
- Characteristic parsing (`_onValuesChanged()`).

Important runtime fields:

- `scanResults`: discovered devices map.
- `isScanning`: controls scan progress UI.
- `device`, `deviceState`: connection status.
- Metrics: `battery`, `heartRate`, `respirationRate`, `stepCount`, `activity`, `cadence`.

### `lib/screens/scan_page.dart`

- Home screen.
- Shows:
  - Idle state with scan action.
  - Scanning state.
  - Discovered devices view through `Carousel`.
- Navigates to `DevicePage` after user selects device.

### `lib/widgets/carousel.dart`

- Builds paged cards from `scanResults`.
- On tap:
  - Calls `model.connect(result.device)`.
  - Triggers navigation callback to device metrics screen.

### `lib/screens/device_page.dart`

- Displays connection state.
- Displays metric tiles for all supported values.
- Offers disconnect action when connected.

### `lib/util/constants.dart`

- BLE UUID constants used to identify target services/characteristics.

## 5) BLE data processing details

### Scanning

- `flutter_blue.scan(timeout: Duration(seconds: 5))`
- Adds only devices where:
  - `scanResult.advertisementData.localName.startsWith('HX-')`

### Connection and discovery

- Connects with 4-second timeout.
- Subscribes to device connection state stream.
- On connected state:
  - Calls `discoverServices()`
  - Attempts to find target characteristics by UUID.

### Notifications

- Enables notification per characteristic.
- Listens for value changes.
- For every change:
  - Parses raw bytes.
  - Updates corresponding metric variable.
  - Calls `notifyListeners()`.

### Metric parsing logic

- Heart rate: second byte.
- Respiration rate: second byte.
- Battery: first byte.
- Accelerometer packet contains a flags byte:
  - Bit 0 -> Step count present.
  - Bit 1 -> Activity present.
  - Bit 2 -> Cadence present.
- Data indices are moved based on which flags are present.

## 6) Runtime sequence (technical)

1. `main()` runs app.
2. `ScanPage` appears.
3. `startBluetooth()` initializes adapter state if needed.
4. User initiates scan.
5. Matching devices populate `scanResults`.
6. User selects one device.
7. `connect()` sets up connection + state listeners.
8. On connected, services discovered.
9. `_setNotifications()` subscribes to all target characteristics.
10. `_onValuesChanged()` parses incoming data.
11. UI rebuilds with latest metric values.

## 7) How to run locally

1. Install Flutter and Android toolchain.
2. Run:
   - `flutter doctor`
   - `flutter pub get`
   - `flutter run`
3. Ensure phone/emulator Bluetooth and required permissions are enabled.

## 8) Troubleshooting

- `flutter: command not found`  
  Flutter SDK is not installed or not added to PATH.

- No devices found while scanning  
  Ensure Hexoskin device is powered on, advertising, and close enough.

- BLE not working on Android  
  Check Bluetooth/location permissions and that Bluetooth is ON.

- Connected but no values  
  Device may not expose expected UUIDs in current mode; verify BLE profile compatibility.

## 9) Suggested naming and branding

- Product name: `HexoVitals BLE Monitor`
- Short code name: `hexovitals_ble`

This keeps the project identity clear for resume, portfolio, and GitHub presentation.
