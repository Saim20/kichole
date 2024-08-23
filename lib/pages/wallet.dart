import 'package:flutter/material.dart';
import 'package:kichole/pages/wallet/cart_tab.dart';
import 'package:kichole/pages/wallet/tickets_tab.dart';
import 'package:kichole/pages/wallet/wishlist_tab.dart';
import 'package:kichole/widgets/user_avatar.dart';

class WalletView extends StatefulWidget {
  const WalletView({super.key});

  static const routeName = '/wallet';

  @override
  State<WalletView> createState() => _WalletViewState();
}

class _WalletViewState extends State<WalletView>
    with TickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  TabController? _tabController;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    _tabController = TabController(length: 3, vsync: this);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20, 10, 10, 10),
                    child: Text(
                      'Your Purse',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                UserAvatar(),
              ],
            ),
            TabBar(
              controller: _tabController,
              tabAlignment: TabAlignment.start,
              isScrollable: true,
              tabs: const [
                Tab(
                  text: 'Cart',
                ),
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
                  CartTabView(),
                  TicketsTabView(),
                  WishlistTabView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
