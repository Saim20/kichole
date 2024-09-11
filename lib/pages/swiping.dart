import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:kichole/helpers/date_time_helpers.dart';
import 'package:kichole/helpers/responsiveness.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:provider/provider.dart';

class SwipingView extends StatefulWidget {
  const SwipingView({super.key});

  @override
  State<SwipingView> createState() => _SwipingViewState();
}

class _SwipingViewState extends State<SwipingView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Builder(builder: (context) {
            log('Events to swipe: ${context.read<DataProvider>().eventsToSwipe!.length}');
            if (context.read<DataProvider>().eventsToSwipe!.isEmpty) {
              Future.delayed(const Duration(seconds: 0)).then((value) {
                context.read<DataProvider>().resetSwipedEvents();
              });
              return const Center(
                child: Text("No events to swipe"),
              );
            }
            return Stack(
              children: context
                  .watch<DataProvider>()
                  .eventsToSwipe!
                  .values
                  .map((event) {
                String id = event.id;
                return Dismissible(
                  key: Key(id),
                  direction: DismissDirection.horizontal,
                  onResize: () {},
                  onDismissed: (direction) {
                    setState(() {
                      context.read<DataProvider>().swipeEvent(
                          event, direction == DismissDirection.startToEnd);
                    });
                    if (direction == DismissDirection.endToStart) {
                      // Handle left swipe
                      log("Swiped left on card $id");
                    } else if (direction == DismissDirection.startToEnd) {
                      // Handle right swipe
                      if (!context.read<DataProvider>().isLiked(event)) {
                        context.read<DataProvider>().toggleWishList(event);
                      }
                      log("Swiped right on card $id");
                    }
                  },
                  background: Container(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    alignment: Alignment.centerLeft,
                    child: const Padding(
                      padding: EdgeInsets.all(15.0),
                      child: Icon(
                        Icons.favorite,
                        color: Colors.pink,
                        size: 60,
                      ),
                    ),
                  ),
                  secondaryBackground: Container(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    alignment: Alignment.centerRight,
                    child: const Padding(
                      padding: EdgeInsets.all(15.0),
                      child: Icon(
                        Icons.cancel_outlined,
                        color: Colors.red,
                        size: 60,
                      ),
                    ),
                  ),
                  child: Container(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Card(
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(15.0),
                              child: CachedNetworkImage(
                                imageUrl: event.imageUrl,
                                width: screenWidth(context),
                                height: screenHeight(context),
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              left: 0,
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter,
                                    colors: [
                                      Colors.black.withOpacity(0.8),
                                      Colors.black.withOpacity(0.7),
                                      Colors.black.withOpacity(0.6),
                                      Colors.black.withOpacity(0.5),
                                      Colors.black.withOpacity(0.4),
                                      Colors.black.withOpacity(0.2),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                                width: screenWidth(context),
                                height: 150,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 15),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        event.title,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        event.host,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                        ),
                                      ),
                                      Text(
                                        "Starts: ${dateTimeToDDMMMMYYYY(event.startDate)}",
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            );
          }),
        ),
      ),
    );
  }
}
