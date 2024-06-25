import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/pages/discovery.dart';
import 'package:kichole/pages/wallet.dart';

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
      extendBody: true,
      body: widget.child,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Theme.of(context).colorScheme.primary,
        child: Transform.rotate(
          angle: 0.12,
          child: const Icon(
            Icons.question_mark,
            size: 50,
            shadows: [
              BoxShadow(
                color: Colors.black,
                blurRadius: 7,
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            BottomAppBarButton(
              index: 0,
              selected: selected,
              icon: Icons.star,
              onPressed: (index) {
                setState(() {
                  selected = index;
                });
                context.go(DiscoveryView.routeName);
              },
            ),
            BottomAppBarButton(
              index: 1,
              selected: selected,
              icon: Icons.yard,
              onPressed: (index) {
                setState(() {
                  selected = index;
                });
                // context.go(DiscoveryView.routeName);
              },
            ),
            const SizedBox(
              width: 10,
            ),
            BottomAppBarButton(
              index: 2,
              selected: selected,
              icon: Icons.wallet,
              onPressed: (index) {
                setState(() {
                  selected = index;
                });
                context.go(WalletView.routeName);
              },
            ),
            BottomAppBarButton(
              index: 3,
              selected: selected,
              icon: Icons.settings,
              onPressed: (index) {
                setState(() {
                  selected = index;
                });
                // context.go(DiscoveryView.routeName);
              },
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
  final IconData icon;
  final Function(int index) onPressed;

  @override
  State<BottomAppBarButton> createState() => _BottomAppBarButtonState();
}

class _BottomAppBarButtonState extends State<BottomAppBarButton> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        widget.icon,
      ),
      onPressed: () {
        widget.onPressed(widget.index);
      },
      color: widget.index == widget.selected
          ? Theme.of(context).colorScheme.onSurface
          : Theme.of(context).iconTheme.color,
    );
  }
}
