import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/data/categories.dart';
import 'package:kichole/helpers/responsiveness.dart';
import 'package:kichole/pages/event_details.dart';
import 'package:kichole/pages/wallet/event_acctions.dart';
import 'package:kichole/samples.dart';
import 'package:kichole/widgets/user_avatar.dart';

class DiscoveryView extends StatefulWidget {
  const DiscoveryView({super.key});

  static const routeName = '/';

  @override
  State<DiscoveryView> createState() => _DiscoveryViewState();
}

class _DiscoveryViewState extends State<DiscoveryView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      body: ListView(
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    decoration: InputDecoration(
                      fillColor: const Color(0xFFD9D9D9),
                      filled: true,
                      hintStyle: TextStyle(color: Colors.grey[600]),
                      contentPadding: EdgeInsets.zero,
                      suffixIconColor: Colors.grey[800],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      labelStyle: TextStyle(
                        color: Colors.grey[800],
                        backgroundColor: const Color(0xFFD9D9D9),
                      ),
                      hintText: 'Search',
                      prefixIcon: const Icon(Icons.search),
                    ),
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              const UserAvatar(),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                      child: SizedBox(
                        height: 165,
                        width: screenWidth(context),
                        child: InkWell(
                          onTap: () {
                            context.push(
                              EventDetailsView.routeName,
                              extra: sampleEvents[0],
                            );
                          },
                          child: Card(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                imageUrl:sampleEvents[0].imageUrl,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                      child: SizedBox(
                        height: 165,
                        width: screenWidth(context),
                        child: InkWell(
                          onTap: () {
                            context.push(
                              EventDetailsView.routeName,
                              extra: sampleEvents[1],
                            );
                          },
                          child: Card(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                imageUrl:sampleEvents[1].imageUrl,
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
                  padding: const EdgeInsets.fromLTRB(0, 8, 8, 8),
                  child: SizedBox(
                    height: 347,
                    child: Card(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CachedNetworkImage(
                          imageUrl:
                              'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2F3.png?alt=media&token=847351f1-55bd-4f90-823f-7ed3c37c9177',
                          fit: BoxFit.cover,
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
                  padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                  child: SizedBox(
                    height: 111,
                    width: screenWidth(context),
                    child: InkWell(
                      onTap: () {
                        context.push(
                          EventDetailsView.routeName,
                          extra: sampleEvents[2],
                        );
                      },
                      child: Card(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: CachedNetworkImage(
                            imageUrl:sampleEvents[2].imageUrl,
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
                  padding: const EdgeInsets.fromLTRB(0, 0, 8, 8),
                  child: SizedBox(
                    height: 111,
                    width: screenWidth(context),
                    child: InkWell(
                      onTap: () {
                        context.push(
                          EventDetailsView.routeName,
                          extra: sampleEvents[3],
                        );
                      },
                      child: Card(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: CachedNetworkImage(
                            imageUrl:sampleEvents[3].imageUrl,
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
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
            child: SizedBox(
              height: 180,
              width: screenWidth(context),
              child: Stack(
                children: [
                  InkWell(
                    onTap: () {
                      context.push(
                        EventDetailsView.routeName,
                        extra: sampleEvents[12],
                      );
                    },
                    child: LayoutBuilder(builder: (context, constraints) {
                      return Card(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: CachedNetworkImage(
                            imageUrl:sampleEvents[12].imageUrl,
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
                    child: actionsRow(sampleEvents[12]),
                  ),
                ],
              ),
            ),
          ),
          ...categories.map(
            (category) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 0),
                  child: Text(
                    category,
                    style: const TextStyle(
                      fontSize: 24,
                    ),
                  ),
                ),
                SizedBox(
                  height: 180,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      ...(sampleEvents
                              .where((event) => event.category == category)
                              .toList())
                          .map(
                        (event) => Padding(
                          padding: const EdgeInsets.fromLTRB(10, 00, 0, 10),
                          child: Stack(
                            children: [
                              InkWell(
                                onTap: () {
                                  context.push(
                                    EventDetailsView.routeName,
                                    extra: event,
                                  );
                                },
                                child: SizedBox(
                                  width: 300,
                                  child: LayoutBuilder(
                                    builder: (context, constraints) {
                                      return Card(
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: CachedNetworkImage(
                                            imageUrl:event.imageUrl,
                                            fit: BoxFit.cover,
                                            width: constraints.maxWidth,
                                            height: constraints.maxHeight,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 20,
                                right: 20,
                                child: actionsRow(event),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
