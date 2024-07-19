import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/pages/discovery.dart';
import 'package:kichole/pages/event_details.dart';
import 'package:kichole/pages/shell.dart';
import 'package:kichole/pages/sign_up.dart';
import 'package:kichole/pages/wallet.dart';

final GlobalKey<NavigatorState> _rootNavigator = GlobalKey(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigator =
    GlobalKey(debugLabel: 'shell');

class AppRouter {
  late GoRouter router;

  AppRouter() {
    router = GoRouter(
      navigatorKey: _rootNavigator,
      initialLocation: ShellPage.routeName,
      routes: [
        GoRoute(
          path: ShellPage.routeName,
          pageBuilder: (context, state) {
            return const NoTransitionPage(child: ShellPage());
          },
        ),
        GoRoute(
          path: EventDetailsView.routeName,
          pageBuilder: (context, state) {
            return NoTransitionPage(
                child: EventDetailsView(
              event: state.extra as Event,
            ));
          },
        ),
        GoRoute(
          path: SignUpView.routeName,
          pageBuilder: (context, state) {
            return const NoTransitionPage(child: SignUpView());
          },
        ),
      ],
    );
  }
}
