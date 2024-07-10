// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bkash/flutter_bkash.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/helpers/date_time_helpers.dart';
import 'package:kichole/helpers/responsiveness.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/models/ticket.dart';
import 'package:kichole/pages/wallet/event_acctions.dart';
import 'package:kichole/data/samples.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
                      child: actionsRow(widget.event),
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
                                'Tickets Left: ${widget.event.ticketData!.entries.fold<int>(0, (prev, element) {
                              return prev + element.value.$2;
                            }).toString()}')),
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
                                    widget.event.end == widget.event.start
                                        ? dateTimeToDDMMMMYYYY(
                                            widget.event.start!)
                                        : '${dateTimeToDDMMMMYYYY(widget.event.start!)} - ${dateTimeToDDMMMMYYYY(widget.event.end!)}',
                                  ),
                                  subtitle: Text(
                                    widget.event.end == widget.event.start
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
                                  title: Text(widget.event.refundPolicy ??
                                      'No refund applicable'),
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

// ? Ticket buying Functionality
// ? This occurs in four stages
// ? 
// ?
// ?
// ?
// ?
// ?
// ?
// ?
// ?
// ?
// ?
// ?
// ?
// ?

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
