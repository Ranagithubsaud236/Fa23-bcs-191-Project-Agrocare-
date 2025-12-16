// services/language_service.dart
import 'package:flutter/foundation.dart';
import '../utils/constants.dart';

class LanguageService {
  /// Current language code: 'en' or 'ur'
  static final ValueNotifier<String> currentLanguage = ValueNotifier('en');

  static void setLanguage(String code) {
    if (code != currentLanguage.value) {
      currentLanguage.value = code;
    }
  }

  /// Helper to get localized string by key
  static String t(String key) {
    final lang = currentLanguage.value;
    return AppConstants.appStrings[lang]?[key] ?? key;
  }
}
