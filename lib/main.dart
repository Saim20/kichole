import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:kichole/router.dart';
import 'package:kichole/services/auth_provider.dart';
import 'package:kichole/services/database_services.dart';
import 'package:kichole/theme.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

void main() async {
  DatabaseServices databaseServices = DatabaseServices();
  AuthProvider authProvider = AuthProvider(databaseServices: databaseServices);

  AppRouter appRouter = AppRouter();

  String storageLocation = (await getApplicationDocumentsDirectory()).path;
  await FastCachedImageConfig.init(subDir: storageLocation, clearCacheAfter: const Duration(days: 15));

  runApp(
    MainApp(
      providers: [
        ChangeNotifierProvider(create: (_) => authProvider),
      ],
      appRouter: appRouter,
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({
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
      child: MaterialApp.router(
        routerConfig: appRouter.router,
        themeMode: ThemeMode.dark,
        theme: lightTheme,
        debugShowCheckedModeBanner: false,
        darkTheme: darkTheme,
      ),
    );
  }
}
