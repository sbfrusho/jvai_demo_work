
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/state_manager.dart';

class LocalNotificationService extends GetxService{
  static final FlutterLocalNotificationsPlugin notification = FlutterLocalNotificationsPlugin();


    Future<LocalNotificationService>  init() async {
      print("DEBUG:  Local Notification Service init started");


      const AndroidInitializationSettings androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

      const InitializationSettings settings = InitializationSettings(android: androidSettings);

      await notification.initialize(settings);

      print("DEBUG: Local Notification Service init completed");
      return this;
    }
  Future<void> showNotification({
    required String title,
    required String body,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'default_channel',
      'Default Channel',
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails details =
        NotificationDetails(android: androidDetails);

    print("DEBUG: Showing Local Notification -> $title | $body");

    await 
      notification.show(
      0,
      title,
      body,
      details,
    );
  }
    //Show Notification
}