import 'package:flutter/material.dart';
import 'package:kichole/pages/wallet/tickets.dart';

class WalletView extends StatefulWidget {
  const WalletView({super.key});

  static const routeName = '/wallet';

  @override
  State<WalletView> createState() => _WalletViewState();
}

class _WalletViewState extends State<WalletView> with TickerProviderStateMixin {
  TabController? _tabController;

  @override
  Widget build(BuildContext context) {
    _tabController = TabController(length: 2, vsync: this);
    return Scaffold(
        body: Column(
      children: [
        const SizedBox(
          height: 20,
        ),
        TabBar(
          controller: _tabController,
          tabs: const [
            Tab(
              text: 'Tickets',
            ),
            Tab(
              text: 'Wishlist',
            ),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: const [
              TicketsView(),
              Center(
                child: Text('Wishlist'),
              ),
            ],
          ),
        ),
      ],
    ));
  }
}
