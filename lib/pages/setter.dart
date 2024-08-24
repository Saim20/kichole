import 'package:flutter/material.dart';
import 'package:kichole/pages/home.dart';
import 'package:kichole/pages/loading.dart';
import 'package:kichole/pages/login.dart';
import 'package:kichole/services/auth_provider.dart';
import 'package:provider/provider.dart';

class SetterPageView extends StatefulWidget {
  const SetterPageView({
    super.key,
  });

  static const routeName = '/';

  @override
  State<SetterPageView> createState() => _SetterPageViewState();
}

class _SetterPageViewState extends State<SetterPageView> {
  int selected = 0;

  @override
  Widget build(BuildContext context) {
    if (context.watch<AuthProvider>().loggedIn == false) {
      return const LoginView();
    } else if (context.watch<AuthProvider>().user == null) {
      return const LoadingView();
    }
    return const HomeView();
  }
}

// class BottomAppBarButton extends StatefulWidget {
//   const BottomAppBarButton({
//     super.key,
//     required this.index,
//     required this.selected,
//     required this.icon,
//     required this.onPressed,
//   });

//   final int index;
//   final int selected;
//   final Widget icon;
//   final Function(int index) onPressed;

//   @override
//   State<BottomAppBarButton> createState() => _BottomAppBarButtonState();
// }

// class _BottomAppBarButtonState extends State<BottomAppBarButton> {
//   @override
//   Widget build(BuildContext context) {
//     return IconButton(
//       icon: widget.icon,
//       onPressed: () {
//         widget.onPressed(widget.index);
//       },
//       color: widget.index == widget.selected
//           ? Theme.of(context).colorScheme.onSurface
//           : Theme.of(context).iconTheme.color,
//     );
//   }
// }
