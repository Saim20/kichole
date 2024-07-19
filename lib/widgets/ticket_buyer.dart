
import 'dart:developer';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bkash/flutter_bkash.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/data/samples.dart';
import 'package:kichole/helpers/date_time_helpers.dart';
import 'package:kichole/helpers/responsiveness.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/models/ticket.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';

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
        ElevatedButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (context) {
                return TicketBuyerPhaseTwo(
                  ticketsToBuy: ticketsToBuy,
                  ticketPrice: ticketPrice!,
                  ticketType: selectedTicketType!,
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
      ],
    );
  }
}

class TicketBuyerPhaseTwo extends StatefulWidget {
  const TicketBuyerPhaseTwo({
    super.key,
    required this.ticketsToBuy,
    required this.ticketPrice,
    required this.event,
    required this.ticketType,
  });

  final int ticketsToBuy;
  final int ticketPrice;
  final String ticketType;
  final Event event;

  @override
  State<TicketBuyerPhaseTwo> createState() => _TicketBuyerPhaseTwoState();
}

class _TicketBuyerPhaseTwoState extends State<TicketBuyerPhaseTwo> {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  @override
  void initState() {
    fullNameController.text = 'John Doe';
    emailController.text = 'johndoe@gmail.com';
    phoneController.text = '01700000000';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
              'Total Price: ${widget.ticketsToBuy * widget.ticketPrice} BDT'),
        ),
        const Divider(),
        const SizedBox(
          height: 10,
        ),
        Form(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                child: TextFormField(
                  controller: fullNameController,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                child: TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                child: TextFormField(
                  controller: phoneController,
                  decoration: const InputDecoration(
                    labelText: 'Phone',
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              )
            ],
          ),
        ),
        Center(
          child: Row(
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
                ),
                child: const Text('Close'),
              ),
              ElevatedButton(
                onPressed: () async {
                  // Generate Ticket
                  Ticket ticket = Ticket(
                    userId: 'sample',
                    eventId: 'sample',
                    code: 'ASVF@243',
                    eventTitle: widget.event.title,
                    expiryDate: widget.event.end ??
                        widget.event.start!.add(const Duration(days: 1)),
                    availed: false,
                    price: widget.ticketPrice,
                    type: widget.ticketType,
                    imageUrl: widget.event.imageUrl,
                  );

                  sampleTickets.add(ticket);
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return TicketBuyerPhaseThree(
                        ticket: ticket,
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
                child: const Text('Confirm'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class TicketBuyerPhaseThree extends StatelessWidget {
  const TicketBuyerPhaseThree({
    super.key,
    required this.ticket,
  });

  final Ticket ticket;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 20,
        ),
        ListTile(
          leading: CircleAvatar(
            radius: 20,
            child: Image.asset('assets/icons/bkash.png'),
          ),
          title: const Text('Add bkash payment method'),
          onTap: () async {
            final bkash = FlutterBkash(
              bkashCredentials: context.read<DataProvider>().bkashCredentials,
            );

            try {
              final agreement = await bkash.createAgreement(context: context);
              context.read<DataProvider>().savePayment(
                    name: 'Bkash',
                    msisdn: agreement.customerMsisdn,
                    id: agreement.agreementId,
                  );
              log(agreement.toString());
            } on BkashFailure catch (e) {
              log(e.message);
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text('Error'),
                    content: Text(e.message),
                    actions: [
                      TextButton(
                        onPressed: () {
                          context.pop();
                        },
                        child: const Text('Close'),
                      )
                    ],
                  );
                },
              );
            }
          },
        ),
        ListTile(
          leading: CircleAvatar(
            radius: 20,
            child: Image.asset('assets/icons/bkash.png'),
          ),
          title: const Text('Pay directly'),
          onTap: () async {
            final bkash = FlutterBkash(
              bkashCredentials: context.read<DataProvider>().bkashCredentials,
            );

            try {
              final response = await bkash.pay(
                context: context,
                amount: ticket.price.toDouble(),
                merchantInvoiceNumber: math.Random().nextInt(100000).toString(),
              );
              log(response.toString());
            } on BkashFailure catch (e) {
              log(e.message);
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text('Error'),
                    content: Text(e.message),
                    actions: [
                      TextButton(
                        onPressed: () {
                          context.pop();
                        },
                        child: const Text('Close'),
                      )
                    ],
                  );
                },
              );
            }
          },
        ),
        ...context.watch<DataProvider>().savedPayments.map(
          (method) {
            return ListTile(
              leading: CircleAvatar(
                radius: 20,
                child: Image.asset('assets/icons/bkash.png'),
              ),
              title: Text(method.name),
              subtitle: Text(method.msisdn),
              onTap: () async {
                final bkash = FlutterBkash(
                  bkashCredentials:
                      context.read<DataProvider>().bkashCredentials,
                );

                try {
                  final payment = await bkash.payWithAgreement(
                    agreementId: method.id,
                    context: context,
                    amount: ticket.price.toDouble(),
                    marchentInvoiceNumber:
                        math.Random().nextInt(100000).toString(),
                  );

                  log(payment.toString());

                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return TicketBuyerPhaseFour(
                        ticket: ticket,
                      );
                    },
                  );
                } on BkashFailure catch (e) {
                  log(e.message);
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text('Error'),
                        content: Text(e.message),
                        actions: [
                          TextButton(
                            onPressed: () {
                              context.pop();
                            },
                            child: const Text('Close'),
                          )
                        ],
                      );
                    },
                  );
                }
              },
            );
          },
        ),
        const SizedBox(
          height: 20,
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
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}

class TicketBuyerPhaseFour extends StatelessWidget {
  const TicketBuyerPhaseFour({
    super.key,
    required this.ticket,
  });

  final Ticket ticket;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 20,
        ),
        SizedBox(
          height: 400,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              SvgPicture.asset('assets/images/ticket_token.svg'),
              SizedBox(
                width: 230,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Event: '),
                        Text(ticket.eventTitle),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Type: '),
                        Text(ticket.type),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Date: '),
                        Text(dateTimeToFormattedString(ticket.expiryDate)),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Time: '),
                        Text(dateTimeToHHMM(ticket.expiryDate)),
                      ],
                    ),
                    const SizedBox(
                      height: 70,
                    ),
                    SizedBox(
                      width: screenWidth(context) - 220,
                      child: QrImageView(
                        data: ticket.code,
                        dataModuleStyle: const QrDataModuleStyle(
                          color: Colors.white,
                          dataModuleShape: QrDataModuleShape.square,
                        ),
                        eyeStyle: const QrEyeStyle(
                            color: Colors.white, eyeShape: QrEyeShape.square),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        ElevatedButton(
          onPressed: () {
            context.pop();
            context.pop();
            context.pop();
            context.pop();
          },
          style: ButtonStyle(
            shape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          child: const Text('Close'),
        ),
      ],
    );
  }
}
