import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_trainee_work/controllers/auth_controller.dart';
import 'package:my_trainee_work/controllers/theme_controller.dart';
import 'package:my_trainee_work/controllers/locale_controller.dart';
import 'package:my_trainee_work/views/welcome_screen.dart';

class HomeScreen extends StatelessWidget {
  final ThemeController themeController = Get.find<ThemeController>();
  final LocaleController localeController = Get.find<LocaleController>();
  final AuthController authController = AuthController.instance;

  @override
  Widget build(BuildContext context) {
    print("DEBUG: Home screen called");

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text("hello".tr)),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Theme change
              ElevatedButton(
                onPressed: () => themeController.toggleTheme(),
                child: Text("theme_change".tr),
              ),

              // Language change
              ElevatedButton(
                onPressed: () {
                  localeController.changeLanguage(
                    localeController.appLocale.value.languageCode == "en"
                        ? "bn"
                        : "en",
                  );
                },
                child: Text("change_lang".tr),
              ),

              const SizedBox(height: 20),

              // Google Sign In
              Obx(() {
                final loading = authController.isLoading.value;

                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black87,
                    elevation: 2,
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                      side: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                  onPressed: loading
                      ? null
                      : () async {
                          final messenger = ScaffoldMessenger.of(context);
                          final result =
                              await authController.signInWithGoogle();
                          if (result != null) {
                            Get.to(() => WelcomeScreen());
                          } else {
                            final msg = authController.errorMessage.value;
                            messenger.showSnackBar(
                              SnackBar(
                                content: Text(
                                  msg.isEmpty
                                      ? "Sign in failed"
                                      : "Error: $msg",
                                ),
                              ),
                            );
                          }
                        },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (loading)
                        const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      else ...[
                        Image.network(
                          'https://developers.google.com/identity/images/g-logo.png',
                          width: 20,
                          height: 20,
                        ),
                        const SizedBox(width: 12),
                        const Text('Sign in with Google'),
                      ],
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
