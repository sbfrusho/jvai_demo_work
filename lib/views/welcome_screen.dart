import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_trainee_work/controllers/auth_controller.dart';
import 'package:my_trainee_work/views/home_screen.dart';

class WelcomeScreen extends StatelessWidget {
  final AuthController authController = AuthController.instance;

  @override
  Widget build(BuildContext context) {
    final name = authController.getUserDisplayName() ?? 'User';
    final email = authController.getUserEmail();

    return Scaffold(
      appBar: AppBar(title: const Text('Welcome')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.celebration,
              size: 64,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              'Welcome, $name',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            if (email != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(email, style: TextStyle(color: Colors.grey[700])),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.offAll(() => HomeScreen()),
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
