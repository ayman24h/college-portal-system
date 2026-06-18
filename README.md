# 🎓 Modern Academy Portal

A Flutter mobile application for Modern Academy students. The app provides student login, academic dashboard, course browsing, course registration, cart checkout, receipts, and access to course content.

> **Important:** The mobile app is student-focused only. Admin features are now available through the web dashboard only.

---

## ✨ Features

### 👨‍🎓 Student Mobile Features
- Secure student authentication
- Academic dashboard showing GPA, enrolled courses, credit hours, and notices
- Course catalog with search and semester filtering
- Shopping cart for course registration
- Review and checkout flow
- PDF receipt generation and printing/sharing
- Course content access for paid registrations
- Weekly materials, videos, links, and documents

### 🌐 Web Dashboard
- Admin functionality is handled from the web version only
- Registration management
- Course/content management
- Student registration monitoring
- Improved web UI/UX and management flow

### 🎨 UI/UX Features
- Modern Material Design interface
- Responsive mobile layouts
- Loading, error, and empty states
- Clean card-based screens
- Custom app launcher icon support

---

## 🏗️ Architecture

This project follows a feature-based Clean Architecture style:

```text
lib/
├── core/               # Shared utilities, config, API, routing, theme
└── features/           # Independent feature modules
    ├── auth/           # Authentication
    ├── dashboard/      # Student Dashboard
    ├── courses/        # Course Catalog
    ├── cart/           # Shopping Cart
    ├── checkout/       # Payment & Registration Completion
    └── content/        # Course Content
```

Each feature is structured around:

```text
data/           # Models, remote data sources, repositories
presentation/   # Cubits, states, pages, widgets
```

---

## 🛠️ Tech Stack

- **Flutter / Dart**
- **flutter_bloc** for Cubit/BLoC state management
- **Dio** for API networking
- **SharedPreferences** for local token/user storage
- **Equatable** for state equality
- **PDF / Printing** for receipts
- **URL Launcher** for external course resources
- **flutter_launcher_icons** for app icon generation

---

## ⚙️ API Configuration

The app depends on the backend API. Before running the app, make sure the backend is running and update the mobile base URL.

Open:

```text
lib/core/config/app_config.dart
```

Then update the base URL according to your environment.

### ✅ Real Android Device

Use your computer local network IP address:

```dart
static const String baseUrl = 'http://192.168.x.x:8081/api';
```

Example:

```dart
static const String baseUrl = 'http://192.168.0.164:8081/api';
```

The phone and the backend server must be connected to the same Wi-Fi network.

### ✅ Android Emulator

Use:

```dart
static const String baseUrl = 'http://10.0.2.2:8081/api';
```

`10.0.2.2` points from the Android emulator to your host machine.

### ✅ Physical Device with USB Debugging

You can still use your local IP address:

```dart
static const String baseUrl = 'http://192.168.x.x:8081/api';
```

Make sure:

- Backend is running
- Phone and laptop are on the same network
- Firewall allows the backend port
- The backend port matches your configuration, for example `8081`

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK installed
- Dart SDK installed
- Android Studio or VS Code
- Android device or emulator
- Backend API running

Check Flutter setup:

```bash
flutter doctor
```

---

## 📦 Installation

### 1. Clone the repository

```bash
git clone https://github.com/ayman24h/Modern-Academy-portal-.git
cd Modern-Academy-portal-
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Configure the API Base URL

Edit:

```text
lib/core/config/app_config.dart
```

Choose the correct URL:

```dart
// Android Emulator
http://10.0.2.2:8081/api

// Real Phone
http://YOUR_PC_LOCAL_IP:8081/api
```

### 4. Run the app

```bash
flutter run
```

---

## 📱 Running on a Real Phone

1. Enable Developer Options on the phone
2. Enable USB Debugging
3. Connect the phone with USB
4. Confirm the debugging permission popup
5. Run:

```bash
flutter devices
flutter run
```

If the API does not load on a real phone, check:

- The base URL uses the computer IP, not `localhost`
- The backend port is correct
- The phone and computer are on the same Wi-Fi
- Windows Firewall is not blocking the port

---

## 🤖 Running on Android Emulator

Use this base URL:

```dart
http://10.0.2.2:8081/api
```

Then run:

```bash
flutter run
```

Do not use `localhost` inside the emulator because it refers to the emulator itself, not your computer.

---

## 🖼️ App Launcher Icon

Place your icon here:

```text
assets/icons/app_logo.png
```

Add this to `pubspec.yaml`:

```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_launcher_icons:
  android: true
  ios: false
  image_path: "assets/icons/app_logo.png"
  adaptive_icon_background: "#FFFFFF"
  adaptive_icon_foreground: "assets/icons/app_logo.png"
```

Generate the Android launcher icon:

```bash
flutter pub get
dart run flutter_launcher_icons
```

> If the project does not include a valid iOS folder, keep `ios: false`.

---

## 🏗️ Build APK

### Debug APK

```bash
flutter build apk --debug
```

Output path:

```text
build/app/outputs/flutter-apk/app-debug.apk
```

### Release APK

```bash
flutter build apk --release
```

Output path:

```text
build/app/outputs/flutter-apk/app-release.apk
```

### Split APKs by CPU Architecture

```bash
flutter build apk --split-per-abi
```

Output files:

```text
build/app/outputs/flutter-apk/app-arm64-v8a-release.apk
build/app/outputs/flutter-apk/app-armeabi-v7a-release.apk
build/app/outputs/flutter-apk/app-x86_64-release.apk
```

Use `app-arm64-v8a-release.apk` for most modern Android phones.

---

## 🔐 Authentication Notes

- The mobile app supports student login only.
- Admin login and admin tools are handled through the web dashboard.
- Tokens are stored locally using SharedPreferences.
- If the session expires, log in again.

---

## 🌐 Backend Notes

The mobile app communicates with the backend for:

- Student authentication
- Dashboard statistics
- Course catalog
- Registrations
- Payments/checkout
- Course content
- Progress tracking

Make sure the backend is running before testing the mobile app.

Example backend URL:

```text
http://192.168.0.164:8081/api
```

---

## 🧪 Testing

Run tests:

```bash
flutter test
```

Run analyzer:

```bash
flutter analyze
```

---

## 📂 Project Structure

```text
lib/
├── core/
│   ├── api/
│   ├── config/
│   ├── constants/
│   ├── errors/
│   ├── storage/
│   ├── utils/
│   └── widgets/
│
├── features/
│   ├── auth/
│   ├── dashboard/
│   ├── courses/
│   ├── cart/
│   ├── checkout/
│   └── content/
│
└── main.dart
```

---

## 👨‍💻 Author

**Ayman**

- GitHub: [@ayman24h](https://github.com/ayman24h)

---

## 📄 License

This project is licensed under the MIT License.

---

Made with ❤️ using Flutter
