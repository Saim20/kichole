import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/data/categories.dart';
import 'package:kichole/helpers/responsiveness.dart';
import 'package:kichole/pages/event_details.dart';
import 'package:kichole/samples.dart';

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
          const Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search',
                      prefixIcon: Icon(Icons.search),
                    ),
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(0, 8, 8, 8),
                child: CircleAvatar(
                  radius: 30,
                  child: Icon(Icons.person),
                ),
              ),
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
                        height: 150,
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
                              child: FastCachedImage(
                                url: sampleEvents[0].imageUrl,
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
                        height: 150,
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
                              child: FastCachedImage(
                                url: sampleEvents[1].imageUrl,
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
              const Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(0, 8, 8, 8),
                  child: SizedBox(
                    height: 308,
                    child: Card(
                      child: Text('Hello World'),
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
                    height: 110,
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
                          child: FastCachedImage(
                            url: sampleEvents[0].imageUrl,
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
                    height: 110,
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
                          child: FastCachedImage(
                            url: sampleEvents[0].imageUrl,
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
          const Padding(
            padding: EdgeInsets.all(10.0),
            child: const Text(
              'Elements',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: SizedBox(
              height: 120,
              width: screenWidth(context),
              child: const Card(
                child: Text('Hello World'),
              ),
            ),
          ),
          ...categories.map((category) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      category,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 200,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        ...(sampleEvents.length > 5
                                ? sampleEvents.sublist(0, 5)
                                : sampleEvents)
                            .map(
                          (event) => Padding(
                            padding: const EdgeInsets.fromLTRB(10, 10, 0, 10),
                            child: InkWell(
                              onTap: () {
                                context.push(
                                  EventDetailsView.routeName,
                                  extra: sampleEvents[0],
                                );
                              },
                              child: SizedBox(
                                width: 270,
                                child: Card(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: FastCachedImage(
                                      url: sampleEvents[0].imageUrl,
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
                  ),
                ],
              )),
        ],
      ),
    );
  }
}
