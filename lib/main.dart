import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_trainee_work/config/app_translation.dart';
import 'package:my_trainee_work/controllers/locale_controller.dart';
import 'package:my_trainee_work/controllers/auth_controller.dart';
import 'package:my_trainee_work/firebase_options.dart';
import 'package:my_trainee_work/services/local_notification_service.dart';
import 'package:my_trainee_work/services/notification_service.dart';
import 'package:my_trainee_work/views/home_screen.dart';
import 'controllers/theme_controller.dart';
import 'config/app_themes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Cloud messaging
  await Get.putAsync<NotificationService>(() async {
    return await NotificationService().init();
  });

  // Local notifications
  await Get.putAsync<LocalNotificationService>(() async {
    return await LocalNotificationService().init();
  });

  // Auth controller
  Get.put<AuthController>(AuthController());

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final ThemeController themeController = Get.put(ThemeController());
  final LocaleController localController = Get.put(LocaleController());

  @override
  Widget build(BuildContext context) {
    print("DEBUG: App Started");

    return Obx(() {
      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: "My Trainee Work",

        translations: AppTranslation(),
        locale: localController.appLocale.value,
        fallbackLocale: const Locale('en', 'US'),

        theme: AppThemes.lightTheme,
        darkTheme: AppThemes.darkTheme,
        themeMode: themeController.themeMode.value,

        home: HomeScreen(),
      );
    });
  }
}
