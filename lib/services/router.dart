import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/models/ticket.dart';
import 'package:kichole/pages/event_details.dart';
import 'package:kichole/pages/forgot.dart';
import 'package:kichole/pages/shell.dart';
import 'package:kichole/pages/sign_up.dart';
import 'package:kichole/pages/test.dart';
import 'package:kichole/pages/ticket_details.dart';

final GlobalKey<NavigatorState> _rootNavigator = GlobalKey(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigator =
    GlobalKey(debugLabel: 'shell');

class AppRouter {
  late GoRouter router;

  AppRouter() {
    router = GoRouter(
      navigatorKey: _rootNavigator,
      // initialLocation: TestPageView.routeName,
      routes: [
        GoRoute(
          path: TestPageView.routeName,
          pageBuilder: (context, state) {
            return const NoTransitionPage(child: TestPageView());
          },
        ),
        GoRoute(
          path: TicketDetailsView.routeName,
          pageBuilder: (context, state) {
            return NoTransitionPage(
                child: TicketDetailsView(
              ticket: state.extra as Ticket,
            ));
          },
        ),
        GoRoute(
          path: ShellPageView.routeName,
          pageBuilder: (context, state) {
            return const NoTransitionPage(child: ShellPageView());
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
          path: ForgotPasswordView.routeName,
          pageBuilder: (context, state) {
            return const NoTransitionPage(child: ForgotPasswordView());
          },
        ),
        GoRoute(
          path: SignUpView.routeName,
          pageBuilder: (context, state) {
            return const NoTransitionPage(child: SignUpView());
          },
        ),
        GoRoute(
          path: ForgotPasswordView.routeName,
          pageBuilder: (context, state) {
            return const NoTransitionPage(child: ForgotPasswordView());
          },
        ),
      ],
    );
  }
}
