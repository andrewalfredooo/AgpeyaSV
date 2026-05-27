// lib/providers/app_settings_provider.dart
//
// STATE MANAGEMENT:
// Persists three settings via SharedPreferences:
//   • fontSize        – reading view font size (12–32 pt)
//   • slideshowFontSize – slideshow card font size (18–48 pt)
//   • darkMode        – light/dark theme

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettingsProvider extends ChangeNotifier {
  static const _keyFontSize          = 'font_size';
  static const _keySlideshowFontSize = 'slideshow_font_size';
  static const _keyDarkMode          = 'dark_mode';

  // Reading view
  static const double minFontSize     = 12.0;
  static const double maxFontSize     = 32.0;
  static const double defaultFontSize = 17.0;

  // Slideshow view
  static const double minSlideFontSize     = 18.0;
  static const double maxSlideFontSize     = 48.0;
  static const double defaultSlideFontSize = 26.0;

  double _fontSize          = defaultFontSize;
  double _slideshowFontSize = defaultSlideFontSize;
  bool   _darkMode          = false;

  late SharedPreferences _prefs;

  double get fontSize          => _fontSize;
  double get slideshowFontSize => _slideshowFontSize;
  bool   get darkMode          => _darkMode;

  Future<void> init() async {
    _prefs             = await SharedPreferences.getInstance();
    _fontSize          = _prefs.getDouble(_keyFontSize)          ?? defaultFontSize;
    _slideshowFontSize = _prefs.getDouble(_keySlideshowFontSize) ?? defaultSlideFontSize;
    _darkMode          = _prefs.getBool(_keyDarkMode)            ?? false;
  }

  // ── Reading font size ────────────────────────────────────────────────────
  void setFontSize(double value) {
    _fontSize = value.clamp(minFontSize, maxFontSize);
    _prefs.setDouble(_keyFontSize, _fontSize);
    notifyListeners();
  }
  void increaseFontSize() => setFontSize(_fontSize + 1);
  void decreaseFontSize() => setFontSize(_fontSize - 1);

  // ── Slideshow font size ──────────────────────────────────────────────────
  void setSlideshowFontSize(double value) {
    _slideshowFontSize = value.clamp(minSlideFontSize, maxSlideFontSize);
    _prefs.setDouble(_keySlideshowFontSize, _slideshowFontSize);
    notifyListeners();
  }
  void increaseSlideshowFontSize() => setSlideshowFontSize(_slideshowFontSize + 2);
  void decreaseSlideshowFontSize() => setSlideshowFontSize(_slideshowFontSize - 2);

  // ── Theme ────────────────────────────────────────────────────────────────
  void toggleTheme() {
    _darkMode = !_darkMode;
    _prefs.setBool(_keyDarkMode, _darkMode);
    notifyListeners();
  }
  void setDarkMode(bool value) {
    _darkMode = value;
    _prefs.setBool(_keyDarkMode, _darkMode);
    notifyListeners();
  }
}
