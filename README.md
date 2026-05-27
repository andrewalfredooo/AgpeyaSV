# Agpeya – Koptisk Bönebok ☩

Complete Flutter app for the Coptic Book of Hours in Swedish.

## Quick Start

```bash
# 1. Install dependencies
flutter pub get

# 2. Run on a connected device or simulator
flutter run

# 3. Build release Android bundle
flutter build appbundle --release

# 4. Build release iOS (macOS + Xcode required)
flutter build ios --release
```

## Project Structure

```
lib/
├── main.dart                        # Entry point
├── data/prayer_data.dart            # All 4 prayers — full Swedish text
├── providers/app_settings_provider.dart  # Font size + theme (ChangeNotifier)
├── theme/app_theme.dart             # Colors, ThemeData light/dark
├── screens/
│   ├── home_screen.dart             # Prayer list
│   ├── prayer_screen.dart           # Reading view
│   ├── slideshow_screen.dart        # Fullscreen presentation mode
│   └── settings_screen.dart         # Font size, theme toggle
└── widgets/section_block.dart       # Typographic block renderer
```

## Before Publishing

### Android
1. Generate a keystore: `keytool -genkey -v -keystore ~/agpeya-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias agpeya`
2. Copy `android/key.properties.template` → `android/key.properties` and fill in passwords
3. Build: `flutter build appbundle --release`
4. Upload `build/app/outputs/bundle/release/app-release.aab` to Play Console

### iOS
1. Open `ios/Runner.xcworkspace` in Xcode
2. Set Bundle ID: `com.agpeya.app` → your actual Bundle ID
3. Select your Apple Developer Team
4. Archive & upload via Xcode Organizer or Transporter

## Features
- 4 complete prayer hours in Swedish (Morgonbönen, Tredje timmen, Elfte timmen, Nattbönen)
- Light / Dark mode (persistent)
- Adjustable font size 12–32pt (persistent)
- Slideshow mode for projector/TV mirroring

*Kyrie Eleison · ☩*
