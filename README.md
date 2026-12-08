# Flutter Firebase Authentication App

A Flutter application with Firebase Authentication integration for user registration and login.

## Features

- 🔐 User Registration with Email & Password
- 🔑 User Login with Email & Password
- 🏠 Home Page with User Profile
- 🚪 Logout Functionality
- ✅ Form Validation
- 🎨 Clean Material Design UI

## Screenshots

[Add your screenshots here]

## Getting Started

### Prerequisites

- Flutter SDK (^3.13.5)
- Firebase Project
- Android Studio / VS Code

### Installation

1. Clone the repository
```bash
git clone https://github.com/ELKHALAbdessamad/flutter-Firebase-.git
cd flutter-Firebase-
```

2. Install dependencies
```bash
flutter pub get
```

3. Configure Firebase
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Enable Email/Password authentication
   - Download `google-services.json` and place it in `android/app/`
   - Run FlutterFire CLI to generate configuration:
```bash
flutterfire configure
```

4. Run the app
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── Screens/
│   ├── login.page.dart      # Login screen
│   ├── register.page.dart   # Registration screen
│   └── home.page.dart       # Home screen
└── auth_error.dart          # Error handling utility
```

## Dependencies

- `firebase_core: ^5.2.0` - Firebase Core SDK
- `firebase_auth: ^7.1.0` - Firebase Authentication
- `cupertino_icons: ^1.0.8` - iOS style icons

## Configuration Files

### Android
- `android/app/build.gradle.kts` - Google Services plugin
- `android/settings.gradle.kts` - Firebase configuration

### Permissions
- Internet permission is required (already added in AndroidManifest.xml)

## Firebase Setup

1. **Authentication Method**: Email/Password must be enabled in Firebase Console
2. **Platform Support**: Currently configured for Android, Web, and macOS
3. **Security**: Remember to add your SHA-1/SHA-256 keys for Android in Firebase Console

## Contributing

Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

## License

This project is open source and available under the [MIT License](LICENSE).

## Author

**Abdessamad ELKHAL**

## Acknowledgments

- Flutter Team
- Firebase Team
- Material Design
