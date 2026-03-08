import 'package:flutter/material.dart';

enum AppLanguage { english, hindi }

class AppStrings {
  static const _strings = {
    AppLanguage.english: {
      'title': 'BrandVibe AI',
      'subtitle': 'Generate festival-ready product creatives',
      'goToUpload': 'Start Designing',
      'upload': 'Upload',
      'brandName': 'Brand Name',
      'festival': 'Festival Theme',
      'pickImage': 'Pick Product Photo',
      'generate': 'Generate Graphic',
      'result': 'Result Gallery',
      'emptyState': 'Your generated design will appear here.',
      'uploading': 'Uploading image...',
      'processing': 'Generating creative...',
      'toggleLanguage': 'हिन्दी',
      'selectFestival': 'Select theme',
    },
    AppLanguage.hindi: {
      'title': 'ब्रांडवाइब एआई',
      'subtitle': 'त्योहारों के लिए प्रोफेशनल डिजाइन बनाएं',
      'goToUpload': 'डिजाइन शुरू करें',
      'upload': 'अपलोड',
      'brandName': 'ब्रांड नाम',
      'festival': 'त्योहार थीम',
      'pickImage': 'प्रोडक्ट फोटो चुनें',
      'generate': 'ग्राफिक बनाएं',
      'result': 'रिज़ल्ट गैलरी',
      'emptyState': 'आपका बनाया हुआ डिजाइन यहाँ दिखेगा।',
      'uploading': 'इमेज अपलोड हो रही है...',
      'processing': 'क्रिएटिव तैयार हो रहा है...',
      'toggleLanguage': 'English',
      'selectFestival': 'थीम चुनें',
    },
  };

  static String t(AppLanguage language, String key) {
    return _strings[language]?[key] ?? key;
  }
}

class AppLanguageNotifier extends ValueNotifier<AppLanguage> {
  AppLanguageNotifier() : super(AppLanguage.english);

  void toggle() {
    value = value == AppLanguage.english ? AppLanguage.hindi : AppLanguage.english;
  }
}
