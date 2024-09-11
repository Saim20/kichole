import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/helpers/date_time_helpers.dart';
import 'package:kichole/helpers/responsiveness.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:kichole/widgets/event_actions.dart';
import 'package:kichole/widgets/ticket_buyer.dart';
import 'package:provider/provider.dart';

class EventDetailsView extends StatefulWidget {
  const EventDetailsView({
    super.key,
    required this.event,
  });

  static const routeName = '/event-details';
  final Event event;

  @override
  State<EventDetailsView> createState() => _EventDetailsViewState();
}

class _EventDetailsViewState extends State<EventDetailsView> {
  Map<String, dynamic>? ticketData;
  StreamSubscription<DatabaseEvent>? subscription;

  @override
  void initState() {
    context.read<DataProvider>().saveClickedEvent(widget.event);
    subscription = FirebaseDatabase.instance
        .ref('events/${widget.event.id}/tickets')
        .onValue
        .listen((event) {
      final data = event.snapshot.value;
      if (data != null) {
        ticketData = Map<String, int>.from(data as Map<Object?, Object?>);
        if (mounted) {
          setState(() {});
        }
      }
    });
    super.initState();
  }

  @override
  void deactivate() {
    subscription?.cancel();
    super.deactivate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  floating: true,
                  expandedHeight: 200,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      children: [
                        LayoutBuilder(builder: (context, constraints) {
                          return CachedNetworkImage(
                            imageUrl: widget.event.imageUrl,
                            width: constraints.maxWidth,
                            height: constraints.maxHeight,
                            fit: BoxFit.cover,
                          );
                        }),
                        Container(
                          decoration: BoxDecoration(
                              color: Colors.black45.withAlpha(100)),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: actionsRow(widget.event, context),
                    )
                  ],
                  leading: IconButton(
                    onPressed: () {
                      context.pop();
                    },
                    style: const ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.black),
                      foregroundColor: WidgetStatePropertyAll(Colors.white),
                    ),
                    icon: const Icon(Icons.arrow_back),
                  ),
                ),
                SliverList(
                    delegate: SliverChildBuilderDelegate(
                  childCount: 1,
                  (context, index) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(
                          widget.event.title,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        child: Text(
                          widget.event.description,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w300),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                        child: Text(
                          'Ticket Details',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (ticketData != null)
                        SizedBox(
                          height: 58,
                          child: ListView(
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            children: ticketData!.entries
                                .map(
                                  (entry) => Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(8, 8, 8, 0),
                                    child: Chip(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        color: WidgetStatePropertyAll(
                                            Colors.grey[400]),
                                        labelStyle: const TextStyle(
                                          color: Colors.black,
                                        ),
                                        side: BorderSide.none,
                                        label: Text(
                                          '${entry.key} - ${entry.value}',
                                        )),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          width: screenWidth(context),
                          child: Card(
                            color: const Color(0x290080FD),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        CircleAvatar(
                                          radius: 20,
                                          child: Image.asset(
                                            'assets/images/avatar2.png',
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        const Text(
                                          'Ki Chole?',
                                          style: TextStyle(
                                            fontSize: 18,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 40,
                                    width: 130,
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ButtonStyle(
                                        backgroundColor:
                                            const WidgetStatePropertyAll(
                                                Color(0xFF0080FD)),
                                        shape: WidgetStateProperty.all(
                                          RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                      ),
                                      child: const Text('Follow'),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Card(
                          child: Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(10, 10, 10, 0),
                                child: ListTile(
                                  leading: const Icon(Icons.calendar_today),
                                  title: Text(
                                    widget.event.endDate ==
                                            widget.event.startDate
                                        ? dateTimeToDDMMMMYYYY(
                                            widget.event.startDate)
                                        : '${dateTimeToDDMMMMYYYY(widget.event.startDate)} - ${dateTimeToDDMMMMYYYY(widget.event.endDate)}',
                                  ),
                                  subtitle: Text(
                                    widget.event.endDate ==
                                            widget.event.startDate
                                        ? dateTimeToHHMM(widget.event.startDate,
                                            showAmPm: true)
                                        : '${dateTimeToHHMM(widget.event.startDate, showAmPm: true)} to ${dateTimeToHHMM(widget.event.endDate, showAmPm: true)}',
                                  ),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Divider(
                                  color: Colors.white,
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(10, 0, 10, 0),
                                child: ListTile(
                                  leading: const Icon(Icons.location_on),
                                  title: Text(widget.event.address),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Divider(
                                  color: Colors.white,
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(10, 0, 10, 0),
                                child: ListTile(
                                  leading: const Icon(Icons.receipt),
                                  title: Text(widget.event.refundPolicy),
                                ),
                              ),
                              if (widget.event.dressCode != null)
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  child: Divider(
                                    color: Colors.white,
                                  ),
                                ),
                              if (widget.event.dressCode != null)
                                Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(10, 0, 10, 0),
                                  child: ListTile(
                                    leading: const Icon(Icons.wc),
                                    title: Text(widget.event.dressCode!),
                                  ),
                                ),
                              if (widget.event.otherTiles.isNotEmpty)
                                ...widget.event.otherTiles.map(
                                  (tile) => Column(
                                    children: [
                                      const Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 20),
                                        child: Divider(
                                          color: Colors.white,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                            10, 0, 10, 0),
                                        child: ListTile(
                                          leading: const Icon(Icons.check),
                                          title: Text(tile),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              const SizedBox(
                                height: 10,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ))
              ],
            ),
          ),
          Container(
            width: screenWidth(context),
            color: Theme.of(context).colorScheme.surface,
            height: 110,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 5,
                ),
                Text(
                  '${widget.event.ticketData!.entries.first.value.$1.toString()}/- BDT',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                SizedBox(
                  height: 50,
                  width: 200,
                  child: ElevatedButton(
                    onPressed: () {
                      // show bottom sheet
                      showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return TicketBuyer(
                            event: widget.event,
                          );
                        },
                      );
                    },
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    child: const Text('Buy Ticket'),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
