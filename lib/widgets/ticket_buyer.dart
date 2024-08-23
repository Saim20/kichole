
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/models/event.dart';

class TicketBuyer extends StatefulWidget {
  const TicketBuyer({
    super.key,
    required this.event,
  });

  /// Initiates the buying mechanism

  final Event event;

  @override
  State<TicketBuyer> createState() => _TicketBuyerState();
}

class _TicketBuyerState extends State<TicketBuyer> {
  int ticketsToBuy = 1;
  String? selectedTicketType;
  int? ticketPrice;

  @override
  Widget build(BuildContext context) {
    if (selectedTicketType == null || ticketPrice == null) {
      selectedTicketType = widget.event.ticketData!.entries.first.key;
      ticketPrice = widget.event.ticketData!.entries.first.value.$1;
    }
    return Column(
      children: [
        const SizedBox(
          height: 10,
        ),
        ...widget.event.ticketData!.entries.map((e) {
          return RadioListTile(
            value: e.key,
            groupValue: selectedTicketType,
            onChanged: (value) {
              setState(() {
                selectedTicketType = value;
                ticketPrice = widget.event.ticketData![value]!.$1;
              });
            },
            title: Text(e.key),
            subtitle: Text('${e.value.$1}/- BDT/Person'),
          );
        }),
        const Divider(),
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(
                    Theme.of(context).colorScheme.surface),
              ),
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
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(
                    Theme.of(context).colorScheme.surface),
              ),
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
          height: 15,
        ),
        const Divider(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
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
                  backgroundColor: const WidgetStatePropertyAll(Colors.red)),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                context.pop();
                context.push('/tickets/booking', extra: {
                  'event': widget.event,
                  'ticketsToBuy': ticketsToBuy,
                  'ticketPrice': ticketPrice,
                  'ticketType': selectedTicketType,
                });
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
        ),
      ],
    );
  }
}