import 'package:get/get.dart';

class AppTranslation extends Translations{
  @override
  // TODO: implement keys
  Map<String, Map<String, String>> get keys => {
    "en_US":{
      "hello":"Hello World",
      "change_lang":"Change Language",
      "theme_change":"Theme Change"
    },
    "bn_BD" : {
      "hello" : "হ্যালো ওয়ার্ল্ড",
      "change_lang":"ভাষা পরিবর্তন করুন",
      "theme_change":"থিম পরিবর্তন"
    }
  };
}