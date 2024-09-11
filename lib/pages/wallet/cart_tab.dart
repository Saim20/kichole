import 'dart:developer';
import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bkash/flutter_bkash.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/helpers/date_time_helpers.dart';
import 'package:kichole/helpers/result_processor.dart';
import 'package:kichole/models/saved_payment.dart';
import 'package:kichole/models/ticket.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:kichole/widgets/loading_button.dart';
import 'package:kichole/widgets/loading_text_button.dart';
import 'package:provider/provider.dart';

class CartTabView extends StatefulWidget {
  const CartTabView({super.key});

  static const String routeName = '/cart';

  @override
  State<CartTabView> createState() => _CartTabViewState();
}

class _CartTabViewState extends State<CartTabView> {
  List<int> paymentMethods = [0];
  late int selectedPaymentMethod = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    paymentMethods = [0];
    return Scaffold(
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(30, 10, 10, 0),
            child: Text(
              'Booked Tickets',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          ...context.watch<DataProvider>().ticketCart.map(
            (ticket) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                child: Card(
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(15),
                          bottomLeft: Radius.circular(15),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: ticket.imageUrl,
                          width: 120,
                          height: 70,
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(ticket.eventTitle),
                                Text(
                                    'Valid till: ${dateTimeToDDMMMMYYYY(ticket.validity)}'),
                              ],
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      title: const Text('Delete Ticket'),
                                      content: const Text(
                                          'Are you sure you want to delete this ticket?'),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            context.pop();
                                          },
                                          child: const Text('Cancel'),
                                        ),
                                        LoadingTextButton(
                                          onPressed: () async {
                                            String result = await context
                                                .read<DataProvider>()
                                                .removeTicketFromCart(ticket);
                                            resultProcessor(
                                              result: result,
                                              successMessage:
                                                  'Ticket removed from cart',
                                              context: context,
                                            );
                                            context.pop(context);
                                          },
                                          child: const Text('Delete'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
            child: Card(
              elevation: 0,
              color: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(
                  color: Colors.grey[400]!,
                  width: 2,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 30, top: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Icon(Icons.airplane_ticket_outlined),
                        const SizedBox(
                          width: 10,
                        ),
                        Text(
                          'In cart',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Number of tickets'),
                        Text(
                            '${context.read<DataProvider>().ticketCart.length}'),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total price:'),
                        Text(
                            '৳ ${context.read<DataProvider>().getCartTotal()}'),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
          ),
          if (context.read<DataProvider>().getCartTotal() > 0)
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Card(
                elevation: 0,
                color: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(
                    color: Colors.grey[400]!,
                    width: 2,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 30, top: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Icon(Icons.credit_card),
                          const SizedBox(
                            width: 10,
                          ),
                          Text(
                            'Payment Methods',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    ListTile(
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.transparent,
                        child: Image.asset('assets/icons/bkash.png'),
                      ),
                      title: const Text('Add bkash payment method'),
                      onTap: () async {
                        final bkash = FlutterBkash(
                          bkashCredentials:
                              context.read<DataProvider>().bkashCredentials,
                        );

                        try {
                          final agreement =
                              await bkash.createAgreement(context: context);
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
                                      Navigator.pop(context);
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
                    RadioListTile(
                      value: paymentMethods.first,
                      groupValue: selectedPaymentMethod,
                      title: const Text('Pay directly (Bkash)'),
                      onChanged: (method) {
                        setState(() {
                          selectedPaymentMethod = method as int;
                        });
                      },
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount:
                          context.watch<DataProvider>().savedPayments.length,
                      itemBuilder: (context, index) {
                        final paymentMethod =
                            context.read<DataProvider>().savedPayments[index];
                        return RadioListTile(
                          value: index + 1,
                          groupValue: selectedPaymentMethod,
                          title: Text(paymentMethod.name),
                          subtitle: Text(paymentMethod.msisdn),
                          onChanged: (method) {
                            setState(() {
                              selectedPaymentMethod = method as int;
                            });
                          },
                        );
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
          if (context.read<DataProvider>().getCartTotal() > 0)
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: LoadingButton(
                onPressed: () async {
                  if (selectedPaymentMethod == 0) {
                    await payDirectly(
                      context,
                      context.read<DataProvider>().getCartTotal(),
                      context.read<DataProvider>().ticketCart,
                    );
                  } else {
                    await payWithAgreement(
                      context,
                      context
                          .read<DataProvider>()
                          .savedPayments[selectedPaymentMethod - 1],
                      context.read<DataProvider>().getCartTotal(),
                      context.read<DataProvider>().ticketCart,
                    );
                  }
                },
                child: const Text('Purchase'),
              ),
            ),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}

class DummyResponse {
  String customerMsisdn;
  String trxId;
  String paymentId;

  DummyResponse({
    required this.customerMsisdn,
    required this.trxId,
    required this.paymentId,
  });
}

payDirectly(BuildContext context, int amount, List<Ticket> tickets) async {
  final bkash = FlutterBkash(
    bkashCredentials: context.read<DataProvider>().bkashCredentials,
  );

  try {
    // final response = await bkash.pay(
    //   context: context,
    //   amount: amount.toDouble(),
    //   merchantInvoiceNumber: math.Random().nextInt(2000000000).toString(),
    // );
    // log(response.toString());

    final response = DummyResponse(
      customerMsisdn: '01700000000',
      trxId: '123456',
      paymentId: '123456',
    );

    final result = await context.read<DataProvider>().payForTickets(
          amount,
          tickets,
          response,
        );

    functionResultProcessor(result, 'Tickets bought successfully!', context);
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
                Navigator.pop(context);
              },
              child: const Text('Close'),
            )
          ],
        );
      },
    );
  } on Exception catch (e) {
    log(e.toString());
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Error'),
          content: const Text("An unknown error occurred"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close'),
            )
          ],
        );
      },
    );
  }
}

payWithAgreement(BuildContext context, SavedPayment paymentMethod, int amount,
    List<Ticket> tickets) async {
  final bkash = FlutterBkash(
    bkashCredentials: context.read<DataProvider>().bkashCredentials,
  );

  try {
    final response = await bkash.payWithAgreement(
      agreementId: paymentMethod.id,
      context: context,
      amount: amount.toDouble(),
      marchentInvoiceNumber: math.Random().nextInt(2000000000).toString(),
    );
    log(response.toString());

    final result = await context.read<DataProvider>().payForTickets(
          amount,
          tickets,
          response,
        );

    functionResultProcessor(result, 'Tickets bought successfully!', context);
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
                Navigator.pop(context);
              },
              child: const Text('Close'),
            )
          ],
        );
      },
    );
  } on Exception catch (e) {
    log(e.toString());
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Error'),
          content: const Text("An unknown error occurred"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close'),
            )
          ],
        );
      },
    );
  }
}
