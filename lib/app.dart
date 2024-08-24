import 'package:flutter/material.dart';
import 'package:kichole/data/theme.dart';
import 'package:kichole/services/router.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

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
      // themeMode: ThemeMode.dark,
      theme: lightTheme,
      debugShowCheckedModeBanner: false,
      darkTheme: darkTheme,
    );
  }
}
