import 'dart:developer';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) {
    // initialise the plugin of flutterlocalnotifications.
    FlutterLocalNotificationsPlugin localNotifications =
        FlutterLocalNotificationsPlugin();

    // app_icon needs to be a added as a drawable
    // resource to the Android head project.
    var android = const AndroidInitializationSettings('@mipmap/ic_launcher');
    var iOS = const DarwinInitializationSettings();

    // initialise settings for both Android and iOS device.
    var settings = InitializationSettings(android: android, iOS: iOS);
    localNotifications.initialize(settings);

    switch (task) {
      case "checkActivity":
        _checkActivity(localNotifications);
        break;
      default:
        log("Unknown task");
        break;
    }
    return Future.value(true);
  });
}

Future _checkActivity(
    FlutterLocalNotificationsPlugin localNotifications) async {
  log("Checking activity");

  // Show a notification after every 15 minute with the first
  // appearance happening a minute after invoking the method
  var androidPlatformChannelSpecifics = const AndroidNotificationDetails(
    'reminder_channel_kichole',
    'Reminders',
    channelDescription: 'Sends reminder notifications',
    importance: Importance.max,
    priority: Priority.high,
  );
  var iOSPlatformChannelSpecifics = const DarwinNotificationDetails();

  // initialise channel platform for both Android and iOS device.
  var platformChannelSpecifics = NotificationDetails(
    android: androidPlatformChannelSpecifics,
    iOS: iOSPlatformChannelSpecifics,
  );

  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? lastCheckIn = prefs.getString('lastCheckIn');
  log('Initialized lastCheckIn: $lastCheckIn');
  if (lastCheckIn != null) {
    DateTime lastCheckInDate = DateTime.parse(lastCheckIn);
    if (DateTime.now().difference(lastCheckInDate).inMinutes > 50) {
      log('Last check-in was more than 1 hour ago');
      await localNotifications.show(
        5,
        'Hola from KiChole',
        'Hello there! Haven\'t seen you in a while. How about a quick check-in?',
        platformChannelSpecifics,
        payload: 'CheckIn',
      );
    }
  }
}
