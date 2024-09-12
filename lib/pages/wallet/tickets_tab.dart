import 'package:flutter/material.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:kichole/widgets/ticket_card.dart';
import 'package:provider/provider.dart';

class TicketsTabView extends StatefulWidget {
  const TicketsTabView({super.key});

  static const String routeName = '/wallet/tickets';

  @override
  State<TicketsTabView> createState() => _TicketsTabViewState();
}

class _TicketsTabViewState extends State<TicketsTabView> {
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
              ...context
                  .watch<DataProvider>()
                  .tickets
                  .where((ticket) => !ticket.availed)
                  .map((ticket) {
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
              ...context
                  .watch<DataProvider>()
                  .tickets
                  .where((ticket) => ticket.availed)
                  .map((ticket) {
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
