# Secure Campus Management System (SCMS)

A production-ready Flutter application featuring high-security architecture, banking-style UI, and biometric authentication for student records.

## Features
- **Banking-Style UI**: Modern, high-contrast interface inspired by premium fintech apps.
- **Biometric Security**: FaceID/Fingerprint integration for sensitive data (Results).
- **Security Overlay**: Automatic screen blurring when the app moves to background to prevent shoulder surfing.
- **State Management**: Built with Riverpod 2.x for reactive data binding.
- **Feature-First Architecture**: Organized by business domain for high scalability.

## Prerequisites
- Flutter SDK `^3.0.0`
- Android SDK / Xcode (for iOS)
- Physical device or emulator with biometric support

## Installation

1. Clone the repository:
    git clone https://github.com/your-repo/scms_flutter_app.git
    cd scms_flutter_app

2. Install dependencies:
    flutter pub get

3. Device Specific Setup:
    - **Android**: Ensure your `MainActivity` extends `FlutterFragmentActivity` in `android/app/src/main/kotlin/.../MainActivity.kt`.
    - **iOS**: Add `NSFaceIDUsageDescription` to your `Info.plist`.

4. Run the app:
    flutter run

## Setup Credentials (Mock)
To login, use the following credentials in the login screen:
- **Student ID**: 2024001
- **Password**: password

## Implementation Notes
- **Security Overlay**: Implemented in `lib/shared/widgets/security_overlay.dart`. It uses the `WidgetsBindingObserver` to detect when the app is minimized and blurs the UI.
- **Biometrics**: The `ResultsScreen` demonstrates a "Locked" state. You must trigger a successful `local_auth` call to dekrypt and display the simulated sensitive data.
- **Responsiveness**: Uses `flutter_screenutil` to maintain precise typography and layout scales across different aspect ratios.

## Troubleshooting
- **Biometrics failing on Android emulator**: Ensure you have enrolled fingerprints in the emulator settings (Security > Fingerprint).
- **Missing Lucide Icons**: Ensure `flutter pub get` completed successfully.
