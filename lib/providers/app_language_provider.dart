import 'package:flutter/material.dart';

class AppLanguageProvider extends ChangeNotifier {
  String appLanguage = 'en';

  void changeLanguage(newLanguage) {
    //هنا بنقارن ==
    if (newLanguage == appLanguage) {
      return;
    }
    appLanguage = newLanguage;
    //after change data
    notifyListeners();
  }
}
