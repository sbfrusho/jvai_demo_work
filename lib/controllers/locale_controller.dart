import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocaleController extends GetxController{
  Rx<Locale> appLocale = const Locale('en', 'US').obs;

  void changeLanguage(String languageCode) {
    appLocale.value = Locale(languageCode);
    Get.updateLocale(appLocale.value);
    print("LOCALIZATION DEBUG: Language change -> $languageCode");
    
  }
}