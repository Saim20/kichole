import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/pages/discovery.dart';
import 'package:kichole/pages/loading.dart';
import 'package:kichole/pages/login.dart';
import 'package:kichole/pages/wallet.dart';
import 'package:kichole/services/auth_provider.dart';
import 'package:provider/provider.dart';
import 'package:simple_shadow/simple_shadow.dart';

class ShellPage extends StatefulWidget {
  const ShellPage({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  State<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<ShellPage> {
  int selected = 0;

  

  @override
  Widget build(BuildContext context) {
    if (context.watch<AuthProvider>().loggedIn == false) {
      return const LoginView();
    } else if (context.watch<AuthProvider>().user == null) {
      return const LoadingView();
    }
    return home(context);
  }

  Scaffold home(BuildContext context) {
    log(selected);
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  selected = 0;
                });
                context.go(DiscoveryView.routeName);
              },
              child: Image.asset(
                selected == 0
                    ? 'assets/icons/discover-selected.png'
                    : 'assets/icons/discover.png',
                height: 40,
              ),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  selected = 1;
                });
                context.go(WalletView.routeName);
              },
              child: Image.asset(
                selected == 1
                    ? 'assets/icons/cart-selected.png'
                    : 'assets/icons/cart.png',
                height: 40,
              ),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  selected = 2;
                });
              },
              child: Transform.scale(
                scale: 4,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: SimpleShadow(
                    offset: const Offset(0, 0),
                    sigma: 2,
                    opacity: 1,
                    child: SvgPicture.asset(
                      'assets/icons/kichole.svg',
                      height: 80,
                    ),
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  selected = 3;
                });
              },
              child: Image.asset(
                selected == 3
                    ? 'assets/icons/location-selected.png'
                    : 'assets/icons/location.png',
                height: 40,
              ),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  selected = 4;
                });
              },
              child: Image.asset(
                selected == 4
                    ? 'assets/icons/profile-selected.png'
                    : 'assets/icons/profile.png',
                height: 40,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BottomAppBarButton extends StatefulWidget {
  const BottomAppBarButton({
    super.key,
    required this.index,
    required this.selected,
    required this.icon,
    required this.onPressed,
  });

  final int index;
  final int selected;
  final Widget icon;
  final Function(int index) onPressed;

  @override
  State<BottomAppBarButton> createState() => _BottomAppBarButtonState();
}

class _BottomAppBarButtonState extends State<BottomAppBarButton> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: widget.icon,
      onPressed: () {
        widget.onPressed(widget.index);
      },
      color: widget.index == widget.selected
          ? Theme.of(context).colorScheme.onSurface
          : Theme.of(context).iconTheme.color,
    );
  }
}
