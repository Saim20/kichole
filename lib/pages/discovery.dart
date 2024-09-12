import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/data/categories.dart';
import 'package:kichole/helpers/responsiveness.dart';
import 'package:kichole/pages/all_events.dart';
import 'package:kichole/pages/event_details.dart';
import 'package:kichole/pages/home.dart';
import 'package:kichole/pages/wallet/tickets_tab.dart';
import 'package:kichole/widgets/event_actions.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:kichole/widgets/event_card.dart';
import 'package:kichole/widgets/user_avatar.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class DiscoveryView extends StatefulWidget {
  const DiscoveryView({super.key});

  @override
  State<DiscoveryView> createState() => _DiscoveryViewState();
}

class _DiscoveryViewState extends State<DiscoveryView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    context.read<DataProvider>().fetchEvents();
    super.initState();
  }

  var podPlayerController = PodPlayerController(
    playVideoFrom:
        // PlayVideoFrom.youtube('https://youtu.be/UnXlFLJnOqE'),
        PlayVideoFrom.vimeoPrivateVideos(
      '980431021',
      httpHeaders: {
        'Authorization': 'bearer 57d1d006700ce5d29795b62f5ad8918a',
        'Accept': 'application/vnd.vimeo.*+json;version=3.4'
      },
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    ),
    podPlayerConfig: const PodPlayerConfig(
      // autoPlay: true,
      videoQualityPriority: [720, 360],
      // isLooping: true,
    ),
  );

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (context.watch<DataProvider>().events == null) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }
    if (context.watch<DataProvider>().events!.isEmpty) {
      return const Center(
        child: Text('No events found'),
      );
    }
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/App Top Contrast.png'),
            fit: BoxFit.contain,
            alignment: Alignment.topCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).padding.top),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
                child: SearchAnchor(
                  builder: (BuildContext context, SearchController controller) {
                    return SearchBar(
                      controller: controller,
                      hintText: 'Search',
                      padding: const WidgetStatePropertyAll<EdgeInsets>(
                          EdgeInsets.symmetric(horizontal: 16.0)),
                      onTap: () {
                        controller.openView();
                      },
                      onChanged: (_) {
                        controller.openView();
                      },
                      leading: const Icon(Icons.menu),
                      trailing: const [
                        Icon(Icons.search),
                        SizedBox(width: 8),
                        UserAvatar(),
                      ],
                    );
                  },
                  suggestionsBuilder:
                      (BuildContext context, SearchController controller) {
                    return context
                        .read<DataProvider>()
                        .events!
                        .values
                        .where((event) =>
                            event.title
                                .toLowerCase()
                                .contains(controller.text.toLowerCase()) ||
                            event.category
                                .toLowerCase()
                                .contains(controller.text.toLowerCase()))
                        .map(
                          (event) => ListTile(
                            leading: CachedNetworkImage(
                              imageUrl: event.imageUrl,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                            title: Text(event.title),
                            subtitle: Text(event.category),
                            onTap: () {
                              controller.closeView(event.title);
                              context.push(
                                EventDetailsView.routeName,
                                extra: event,
                              );
                            },
                          ),
                        )
                        .toList();
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
                child: Card(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(30, 30, 30, 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                context.push(AllEventsView.routeName);
                              },
                              child: Column(
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/Planet.svg',
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(height: 5),
                                  const Text('All'),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {},
                              child: Column(
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/CalendarStar.svg',
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(height: 5),
                                  const Text('Events'),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {},
                              child: Column(
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/SealPercent.svg',
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(height: 5),
                                  const Text('Discounts'),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                context.push(TicketsTabView.routeName);
                              },
                              child: Column(
                                children: [
                                  SvgPicture.asset(
                                    'assets/icons/Ticket.svg',
                                    width: 50,
                                    height: 50,
                                    fit: BoxFit.cover,
                                  ),
                                  const SizedBox(height: 5),
                                  const Text('Tickets'),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 22, vertical: 10),
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.window_outlined),
                          label: const Text(
                            'All Categories',
                            style: TextStyle(
                              fontSize: 21,
                            ),
                          ),
                          onPressed: () {
                            context.push(AllEventsView.routeName);
                          },
                          style: ButtonStyle(
                              minimumSize: WidgetStateProperty.all(
                                const Size.fromHeight(50),
                              ),
                              shape: WidgetStatePropertyAll(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              )),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(18, 8, 8, 8),
                          child: SizedBox(
                            height: 165,
                            width: screenWidth(context),
                            child: InkWell(
                              onTap: () {
                                context.push(
                                  EventDetailsView.routeName,
                                  extra: context
                                      .read<DataProvider>()
                                      .events!
                                      .values
                                      .elementAt(0),
                                );
                              },
                              child: Card(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: CachedNetworkImage(
                                    imageUrl: context
                                        .read<DataProvider>()
                                        .events!
                                        .values
                                        .elementAt(0)
                                        .imageUrl,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(18, 0, 8, 8),
                          child: SizedBox(
                            height: 165,
                            width: screenWidth(context),
                            child: InkWell(
                              onTap: () {
                                context.push(
                                  EventDetailsView.routeName,
                                  extra: context
                                      .read<DataProvider>()
                                      .events!
                                      .values
                                      .elementAt(1),
                                );
                              },
                              child: Card(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: CachedNetworkImage(
                                    imageUrl: context
                                        .read<DataProvider>()
                                        .events!
                                        .values
                                        .elementAt(1)
                                        .imageUrl,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 8, 18, 8),
                      child: SizedBox(
                        height: 347,
                        child: Card(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: PodVideoPlayer(
                              frameAspectRatio: 9 / 16,
                              videoAspectRatio: 9 / 16,
                              overlayBuilder: (options) {
                                return const Column(
                                  children: [],
                                );
                              },
                              controller: podPlayerController, //..initialise(),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(18, 0, 8, 8),
                      child: SizedBox(
                        height: 111,
                        width: screenWidth(context),
                        child: InkWell(
                          onTap: () {
                            context.push(
                              EventDetailsView.routeName,
                              extra: context
                                  .read<DataProvider>()
                                  .events!
                                  .values
                                  .elementAt(2),
                            );
                          },
                          child: Card(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                imageUrl: context
                                    .read<DataProvider>()
                                    .events!
                                    .values
                                    .elementAt(2)
                                    .imageUrl,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 18, 8),
                      child: SizedBox(
                        height: 111,
                        width: screenWidth(context),
                        child: InkWell(
                          onTap: () {
                            context.push(
                              EventDetailsView.routeName,
                              extra: context
                                  .read<DataProvider>()
                                  .events!
                                  .values
                                  .elementAt(3),
                            );
                          },
                          child: Card(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                imageUrl: context
                                    .read<DataProvider>()
                                    .events!
                                    .values
                                    .elementAt(3)
                                    .imageUrl,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: SizedBox(
                  height: 180,
                  width: screenWidth(context),
                  child: Stack(
                    children: [
                      InkWell(
                        onTap: () {
                          context.push(
                            EventDetailsView.routeName,
                            extra: context
                                .read<DataProvider>()
                                .events!
                                .values
                                .elementAt(3),
                          );
                        },
                        child: LayoutBuilder(builder: (context, constraints) {
                          return Card(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                imageUrl: context
                                    .read<DataProvider>()
                                    .events!
                                    .values
                                    .elementAt(3)
                                    .imageUrl,
                                fit: BoxFit.cover,
                                width: constraints.maxWidth,
                                height: constraints.maxHeight,
                              ),
                            ),
                          );
                        }),
                      ),
                      Positioned(
                        top: 20,
                        right: 20,
                        child: actionsRow(
                            context
                                .read<DataProvider>()
                                .events!
                                .values
                                .elementAt(3),
                            context),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ...categories.map(
                (category) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 0, 22, 0),
                      child: Text(
                        category,
                        style: const TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 180,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          const SizedBox(width: 10),
                          ...(context
                                  .read<DataProvider>()
                                  .events!
                                  .values
                                  .where((event) => event.category == category)
                                  .toList())
                              .map(
                            (event) => SizedBox(
                              width: 300,
                              child: EventCard(
                                event: event,
                              ),
                            ),
                          ),
                          const SizedBox(width: 18),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
