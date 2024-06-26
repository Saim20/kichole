import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/pages/discovery.dart';
import 'package:kichole/pages/wallet.dart';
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
    return Scaffold(
      body: widget.child,
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {},
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(100),
      //   ),
      //   backgroundColor: Colors.transparent,
      //   elevation: 0,
      //   foregroundColor: Theme.of(context).colorScheme.primary,
      //   child: Transform.scale(
      //     scale: 4,
      //     child: Padding(
      //       padding: const EdgeInsets.only(top: 10),
      //       child: SvgPicture.asset(
      //         'assets/logos/kichole.svg',
      //       ),
      //     ),
      //   ),
      // ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: InkWell(
                onTap: () {
                  setState(() {
                    selected = 0;
                  });
                  context.go(DiscoveryView.routeName);
                },
                child: SvgPicture.asset(
                  selected == 0
                      ? 'assets/logos/discover-selected.svg'
                      : 'assets/logos/discover.svg',
                  height: 48,
                ),
              ),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  selected = 1;
                });
                context.go(WalletView.routeName);
              },
              child: SvgPicture.asset(
                selected == 1
                    ? 'assets/logos/cart-selected.svg'
                    : 'assets/logos/cart.svg',
                height: 45,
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
                      'assets/logos/kichole.svg',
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
              child: SvgPicture.asset(
                selected == 3
                    ? 'assets/logos/location-selected.svg'
                    : 'assets/logos/location.svg',
                height: 42,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: InkWell(
                onTap: () {
                  setState(() {
                    selected = 4;
                  });
                },
                child: SvgPicture.asset(
                  selected == 4
                      ? 'assets/logos/profile-selected.svg'
                      : 'assets/logos/profile.svg',
                  height: 45,
                ),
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
