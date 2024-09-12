import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kichole/pages/discovery.dart';
import 'package:kichole/pages/map.dart';
import 'package:kichole/pages/profile.dart';
import 'package:kichole/pages/swiping.dart';
import 'package:kichole/pages/wallet.dart';
import 'package:simple_shadow/simple_shadow.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  static final PageController pageController = PageController();
  static int selected = 0;

  static changePage(int selected) {
    return HomeView.pageController.animateToPage(selected,
        duration: const Duration(milliseconds: 100), curve: Curves.bounceIn);
  }

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    // if (selected == 0) {
    //   SystemChrome.setSystemUIOverlayStyle(
    //       const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    // } else {
    //   SystemChrome.setSystemUIOverlayStyle(
    //       SystemUiOverlayStyle(statusBarColor: Colors.black.withOpacity(0.4)));
    // }
    return Scaffold(
      body: PageView(
        controller: HomeView.pageController,
        children: const [
          DiscoveryView(),
          WalletView(),
          SwipingView(),
          MapView(),
          ProfileView(),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  HomeView.selected = 0;
                  HomeView.changePage(HomeView.selected);
                });
              },
              child: Image.asset(
                HomeView.selected == 0
                    ? 'assets/icons/discover-selected.png'
                    : 'assets/icons/discover.png',
                height: 40,
              ),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  HomeView.selected = 1;
                  HomeView.changePage(HomeView.selected);
                });
              },
              child: Image.asset(
                HomeView.selected == 1
                    ? 'assets/icons/cart-selected.png'
                    : 'assets/icons/cart.png',
                height: 40,
              ),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  HomeView.selected = 2;
                  HomeView.changePage(HomeView.selected);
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
                  HomeView.selected = 3;
                  HomeView.changePage(HomeView.selected);
                });
              },
              child: Image.asset(
                HomeView.selected == 3
                    ? 'assets/icons/location-selected.png'
                    : 'assets/icons/location.png',
                height: 40,
              ),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  HomeView.selected = 4;
                  HomeView.changePage(HomeView.selected);
                });
              },
              child: Image.asset(
                HomeView.selected == 4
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
