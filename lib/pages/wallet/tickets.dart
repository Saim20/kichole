import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:kichole/models/ticket.dart';
import 'package:kichole/data/samples.dart';

class TicketsView extends StatefulWidget {
  const TicketsView({super.key});

  @override
  State<TicketsView> createState() => _TicketsViewState();
}

class _TicketsViewState extends State<TicketsView> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(10, 10, 0, 0),
          child: Text(
            'Upcoming',
            style: TextStyle(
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
              const SizedBox(
                width: 10,
              ),
              ...sampleTickets.where((ticket) => !ticket.availed).map((ticket) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 0, 10),
                  child: TicketCard(
                    ticket: ticket,
                  ),
                );
              }),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(10, 10, 0, 0),
          child: Text(
            'Availed',
            style: TextStyle(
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
              const SizedBox(
                width: 10,
              ),
              ...sampleTickets.where((ticket) => ticket.availed).map((ticket) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(10, 10, 0, 10),
                  child: TicketCard(
                    ticket: ticket,
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }
}

class TicketCard extends StatelessWidget {
  const TicketCard({
    super.key,
    required this.ticket,
  });

  final Ticket ticket;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: Card(
        child: Stack(
          children: [
            LayoutBuilder(builder: (context, constraints) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  width: constraints.maxWidth,
                  height: constraints.maxHeight,
                  imageUrl: ticket.imageUrl,
                  fit: BoxFit.cover,
                ),
              );
            }),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.black.withOpacity(0.3),
              ),
            ),
            Center(
              child: Text(
                ticket.eventTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
