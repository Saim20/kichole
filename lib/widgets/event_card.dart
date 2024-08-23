import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/pages/event_details.dart';
import 'package:kichole/widgets/event_actions.dart';

class EventCard extends StatelessWidget {
  const EventCard({
    super.key,
    required this.event,
  });

  final Event event;

  @override
  Widget build(BuildContext context) {
    return Padding(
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
                      borderRadius: BorderRadius.circular(8),
                      child: CachedNetworkImage(
                        imageUrl: event.imageUrl,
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
            child: actionsRow(event, context),
          ),
        ],
      ),
    );
  }
}
