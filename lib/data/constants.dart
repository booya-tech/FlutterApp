import 'package:flutter/material.dart';

class KConstants {
  static const String appThemeKey = 'appThemeKey';

  // Unsplash API Configuration
  static const String unsplashAccessKey = 'YMBHRX_VT51ZGRF-lGAMG-kpnV7rg2VhSlxC_YrjlMc';
  static const String unsplashBaseUrl = 'https://api.unsplash.com';
}

class KTextStyle {
  static const TextStyle titleTealStyle = TextStyle(
    color: Colors.teal,
    fontSize: 20.0,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle descriptionStyle = TextStyle(
    fontSize: 16.0,
  );
  static const TextStyle buttonTitleStyle = TextStyle(
    fontSize: 16.0,
  );
  static const TextStyle errorMessageStyle = TextStyle(
    color: Colors.red,
    fontSize: 16.0,
  );
  static const TextStyle authTitleStyle = TextStyle(
    fontSize: 36.0,
    fontWeight: FontWeight.bold,
  );
}

class KValue {
  static const String basicLayout = 'Basic Layout';
  static const String cleanUI = 'Clean UI';
  static const String fixBugs = 'Fix Bugs';
  static const String keyConcepts = 'Key Concepts';
}
