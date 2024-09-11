import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:kichole/app.dart';
import 'package:kichole/data/firebase_options.dart';
import 'package:kichole/services/background_service.dart';
import 'package:kichole/services/firebase_messaging.dart';
import 'package:kichole/services/location_provider.dart';
import 'package:kichole/services/passer_provider.dart';
import 'package:kichole/services/router.dart';
import 'package:kichole/services/auth_provider.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

checkIn() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.setString('lastCheckIn', DateTime.now().toString());
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // * Initialize firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  initializeFirebaseMessaging();

  // For apple platforms, ensure the APNS token is available before making any FCM plugin API calls
  final apnsToken = await FirebaseMessaging.instance.getAPNSToken();
  if (apnsToken != null) {
    // APNS token is available, make FCM plugin API requests...
  }

  LocationProvider locationProvider = LocationProvider();
  DataProvider dataProvider = DataProvider(locationProvider: locationProvider);
  AuthProvider authProvider = AuthProvider(db: dataProvider);
  FilterPasserProvider filterPasserProvider = FilterPasserProvider();

  AppRouter appRouter = AppRouter();

  // * Background notification
  checkIn();
  Workmanager().initialize(
    // The top level function, aka callbackDispatcher
    callbackDispatcher,

    // If enabled it will post a notification whenever
    // the task is running. Handy for debugging tasks
    isInDebugMode: false,
  );
  // Periodic task registration
  Workmanager().registerPeriodicTask(
    "checkActivity",
    "checkActivity",
    frequency: const Duration(hours: 1),
  );

  runApp(
    AppWithProviders(
      providers: [
        ChangeNotifierProvider(create: (_) => dataProvider),
        ChangeNotifierProvider(create: (_) => authProvider),
        ChangeNotifierProvider(create: (_) => locationProvider),
        ChangeNotifierProvider(create: (_) => filterPasserProvider),
      ],
      appRouter: appRouter,
    ),
  );
}
