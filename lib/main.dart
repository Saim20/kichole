import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:kichole/data/firebase_options.dart';
import 'package:kichole/services/firebase_messaging.dart';
import 'package:kichole/services/router.dart';
import 'package:kichole/services/auth_provider.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:kichole/data/theme.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // // * Initialize firebase
  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );

  // initializeFirebaseMessaging();

  // // For apple platforms, ensure the APNS token is available before making any FCM plugin API calls
  // final apnsToken = await FirebaseMessaging.instance.getAPNSToken();
  // if (apnsToken != null) {
  //   // APNS token is available, make FCM plugin API requests...
  // }

  // DataProvider databaseServices = DataProvider();
  // AuthProvider authProvider = AuthProvider(databaseServices: databaseServices);
  // authProvider.registerAuthStateChangesListener();

  AppRouter appRouter = AppRouter();

  // runApp(
  //   MainApp(
  //     providers: [
  //       ChangeNotifierProvider(create: (_) => authProvider),
  //       ChangeNotifierProvider(create: (_) => databaseServices),
  //     ],
  //     appRouter: appRouter,
  //   ),
  // );

  runApp(App(appRouter: appRouter));
}

class AppWithProviders extends StatelessWidget {
  const AppWithProviders({
    super.key,
    required this.providers,
    required this.appRouter,
  });

  final List<SingleChildWidget> providers;
  final AppRouter appRouter;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: providers,
      child: App(appRouter: appRouter),
    );
  }
}

class App extends StatelessWidget {
  const App({
    super.key,
    required this.appRouter,
  });

  final AppRouter appRouter;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter.router,
      themeMode: ThemeMode.dark,
      theme: lightTheme,
      debugShowCheckedModeBanner: false,
      darkTheme: darkTheme,
    );
  }
}
