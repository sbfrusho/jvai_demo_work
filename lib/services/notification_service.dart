import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:my_trainee_work/services/local_notification_service.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handle background message
  print("DEBUG: Background Notification Received");
  print("DEBUG:   Title -> ${message.notification?.title}");
  print("DEBUG:   Body -> ${message.notification?.body}");
}

class NotificationService extends GetxController{
  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;

  Future<NotificationService> init() async {
    print("DEBUG: Notification Service initialized here");

    NotificationSettings settings = await firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    print( "DEBUG: Permission status -> ${settings.authorizationStatus}");

    String? token = await firebaseMessaging.getToken();
    print("DEBUG: FCM Token ->............>>> $token");

    FirebaseMessaging.onMessage.listen((RemoteMessage message){
      print("DEBUG: Foreground Notification Received");

      String title = message.notification?.title ?? "No title";
      String body = message.notification?.body ?? "No body";

      print("DEBUG:   Title -> ${message.notification?.title ?? "No title"}");
      print("DEBUG:   Body -> ${message.notification?.body ?? "No Body"}");

      Get.find<LocalNotificationService>().showNotification(title: title, body: body);
    });

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    print("DEBUG: Notification Service init completed");

    return this;
  }
}