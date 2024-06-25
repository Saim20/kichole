import 'package:fast_cached_network_image/fast_cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/helpers/date_time_helpers.dart';
import 'package:kichole/helpers/responsiveness.dart';
import 'package:kichole/models/event.dart';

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
                          return FastCachedImage(
                            url: widget.event.imageUrl,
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
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.favorite),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.share),
                    ),
                  ],
                  leading: IconButton(
                    onPressed: () {
                      context.pop();
                    },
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
                        padding: const EdgeInsets.fromLTRB(8, 20, 8, 0),
                        child: Chip(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            color: WidgetStatePropertyAll(Colors.grey[400]),
                            labelStyle: const TextStyle(
                              color: Colors.black,
                            ),
                            side: BorderSide.none,
                            label: Text(
                                'Tickets Left: ${widget.event.tickets.toString()}')),
                      ),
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
                        padding: const EdgeInsets.all(10.0),
                        child: Text(
                          widget.event.description!,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w300),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SizedBox(
                          width: screenWidth(context),
                          child: Card(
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
                                    child: Text(
                                      'Hosted by ${widget.event.host}',
                                      style: const TextStyle(
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 40,
                                    width: 130,
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ButtonStyle(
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
                                    widget.event.end == null
                                        ? dateTimeToDDMMMMYYYY(
                                            widget.event.start!)
                                        : '${dateTimeToDDMMMMYYYY(widget.event.start!)} - ${dateTimeToDDMMMMYYYY(widget.event.end!)}',
                                  ),
                                  subtitle: Text(
                                    widget.event.end == null
                                        ? dateTimeToHHMM(widget.event.start!,
                                            showAmPm: true)
                                        : '${dateTimeToHHMM(widget.event.start!, showAmPm: true)} to ${dateTimeToHHMM(widget.event.end!, showAmPm: true)}',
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
                                  title: Text(widget.event.address!),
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
                                  title: Text(widget.event.refundPolicy!),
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
                  '${widget.event.ticketPrice.toString()}/- BDT',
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
                          return const TicketBuyer();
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

class TicketBuyer extends StatefulWidget {
  const TicketBuyer({
    super.key,
  });

  @override
  State<TicketBuyer> createState() => _TicketBuyerState();
}

class _TicketBuyerState extends State<TicketBuyer> {
  int ticketsToBuy = 1;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 10,
        ),
        const Text(
          'Select Ticket Quantity',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                setState(() {
                  ticketsToBuy--;
                });
              },
              icon: const Icon(Icons.remove),
            ),
            const SizedBox(
              width: 10,
            ),
            Text(ticketsToBuy.toString()),
            const SizedBox(
              width: 10,
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  ticketsToBuy++;
                });
              },
              icon: const Icon(Icons.add),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        ElevatedButton(
          onPressed: () {
            context.pop();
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
      ],
    );
  }
}
