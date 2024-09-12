import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/models/ticket.dart';
import 'package:kichole/pages/all_events.dart';
import 'package:kichole/pages/event_details.dart';
import 'package:kichole/pages/forgot.dart';
import 'package:kichole/pages/profile.dart';
import 'package:kichole/pages/setter.dart';
import 'package:kichole/pages/sign_up.dart';
import 'package:kichole/pages/ticket_completion.dart';
import 'package:kichole/pages/ticket_details.dart';
import 'package:kichole/pages/wallet/cart_tab.dart';
import 'package:kichole/pages/wallet/tickets_tab.dart';

final GlobalKey<NavigatorState> _rootNavigator = GlobalKey(debugLabel: 'root');
// final GlobalKey<NavigatorState> _shellNavigator =
//     GlobalKey(debugLabel: 'shell');

class AppRouter {
  late GoRouter router;

  AppRouter() {
    router = GoRouter(
      navigatorKey: _rootNavigator,
      // initialLocation: TestPageView.routeName,
      routes: [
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
          path: SetterPageView.routeName,
          pageBuilder: (context, state) {
            return const NoTransitionPage(child: SetterPageView());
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
        GoRoute(
          path: AllEventsView.routeName,
          pageBuilder: (context, state) {
            return const NoTransitionPage(child: AllEventsView());
          },
        ),
        GoRoute(
          path: CartTabView.routeName,
          pageBuilder: (context, state) {
            return NoTransitionPage(
              child: Scaffold(
                appBar: AppBar(
                  title: const Text('Cart'),
                ),
                body: const CartTabView(),
              ),
            );
          },
        ),
        GoRoute(
          path: TicketBookingView.routeName,
          pageBuilder: (context, state) {
            Map<String, dynamic> data = state.extra as Map<String, dynamic>;
            return NoTransitionPage(
                child: TicketBookingView(
              event: data['event'] as Event,
              ticketsToBuy: data['ticketsToBuy'] as int,
              ticketType: data['ticketType'] as String,
              ticketPrice: data['ticketPrice'] as int,
            ));
          },
        ),
        GoRoute(
          path: ProfileView.routeName,
          pageBuilder: (context, state) {
            return const NoTransitionPage(child: ProfileView());
          },
        ),
        GoRoute(
          path: TicketsTabView.routeName,
          pageBuilder: (context, state) {
            return NoTransitionPage(
                child: Scaffold(
              appBar: AppBar(
                title: const Text('Tickets'),
              ),
              body: const TicketsTabView(),
            ));
          },
        ),
      ],
    );
  }
}
