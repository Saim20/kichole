import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/helpers/date_time_helpers.dart';
import 'package:kichole/pages/event_details.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:provider/provider.dart';

class WishlistTabView extends StatefulWidget {
  const WishlistTabView({super.key});

  @override
  State<WishlistTabView> createState() => _WishlistTabViewState();
}

class _WishlistTabViewState extends State<WishlistTabView> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(
          width: 10,
        ),
        ...context.watch<DataProvider>().getLikedEvents().map((event) {
          return InkWell(
            onTap: () {
              context.push(
                EventDetailsView.routeName,
                extra: event,
              );
            },
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 0, 10),
              child: SizedBox(
                height: 120,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: SizedBox(
                        width: 150,
                        child: Card(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: CachedNetworkImage(
                              imageUrl: event.imageUrl,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              event.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              '${dateTimeToDDMMMMYYYY(event.startDate!)} - ${dateTimeToDDMMMMYYYY(event.endDate!)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                              ),
                            ),
                            // Address
                            Text(
                              event.address!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.fromLTRB(0, 5, 20, 0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Icon(Icons.share),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
