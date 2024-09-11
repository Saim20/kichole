import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/helpers/validators.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/models/friend.dart';
import 'package:kichole/models/ticket.dart';
import 'package:kichole/pages/wallet/cart_tab.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:kichole/widgets/loading_button.dart';
import 'package:provider/provider.dart';

class TicketBookingView extends StatefulWidget {
  const TicketBookingView({
    super.key,
    required this.event,
    required this.ticketsToBuy,
    required this.ticketType,
    required this.ticketPrice,
  });

  static const routeName = '/tickets/booking';

  final Event event;
  final int ticketsToBuy;
  final String ticketType;
  final int ticketPrice;

  @override
  State<TicketBookingView> createState() => _TicketBookingViewState();
}

class _TicketBookingViewState extends State<TicketBookingView> {
  late List<TextEditingController> fullNameControllers;
  late List<TextEditingController> emailControllers;
  late List<TextEditingController> phoneControllers;
  late List<Friend> selectedFriends;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late int ticketsToBuy;

  @override
  void initState() {
    ticketsToBuy = widget.ticketsToBuy;
    selectedFriends = List.generate(
      ticketsToBuy,
      (index) => context.read<DataProvider>().friends.first,
    );
    fullNameControllers = List.generate(
      ticketsToBuy,
      (index) => TextEditingController(),
    );
    emailControllers = List.generate(
      ticketsToBuy,
      (index) => TextEditingController(),
    );
    phoneControllers = List.generate(
      ticketsToBuy,
      (index) => TextEditingController(),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Tickets'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Form(
                key: formKey,
                child: ListView.builder(
                  itemCount: ticketsToBuy,
                  itemBuilder: (context, index) {
                    fullNameControllers[index].text =
                        selectedFriends[index].name;
                    emailControllers[index].text = selectedFriends[index].email;
                    phoneControllers[index].text = selectedFriends[index].phone;
                    return Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                'Ticket ${index + 1}',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ),
                            // * Remove Ticket
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  fullNameControllers.removeAt(index);
                                  emailControllers.removeAt(index);
                                  phoneControllers.removeAt(index);
                                  ticketsToBuy--;
                                });
                              },
                              icon: const Icon(Icons.delete),
                            ),
                          ],
                        ),
                        const Divider(
                          height: 30,
                        ),
                        // * Ticket for
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Padding(
                              padding: EdgeInsets.fromLTRB(20, 0, 10, 0),
                              child: Text('Ticket for'),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(10, 0, 20, 0),
                              child: DropdownButton<Friend>(
                                icon: const Icon(Icons.arrow_drop_down),
                                value: selectedFriends[index],
                                items: context
                                    .watch<DataProvider>()
                                    .friends
                                    .map(
                                      (Friend friend) =>
                                          DropdownMenuItem<Friend>(
                                        value: friend,
                                        child: Row(
                                          children: [
                                            Text(friend.name),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            if (context
                                                    .read<DataProvider>()
                                                    .friends
                                                    .first !=
                                                friend)
                                              IconButton(
                                                onPressed: () {
                                                  context
                                                      .read<DataProvider>()
                                                      .removeFriend(friend);
                                                  setState(() {
                                                    selectedFriends[index] =
                                                        context
                                                            .read<
                                                                DataProvider>()
                                                            .friends
                                                            .first;
                                                  });
                                                },
                                                icon: const Icon(
                                                    Icons.delete_forever),
                                              )
                                          ],
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (value) {
                                  selectedFriends[index] = value!;
                                  fullNameControllers[index].text = value.name;
                                  emailControllers[index].text = value.email;
                                  phoneControllers[index].text = value.phone;
                                  setState(() {});
                                },
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                          child: TextFormField(
                            controller: fullNameControllers[index],
                            decoration: const InputDecoration(
                              labelText: 'Full Name',
                            ),
                            validator: (value) =>
                                value!.isEmpty ? 'Full Name is required' : null,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                          child: TextFormField(
                              controller: emailControllers[index],
                              decoration: const InputDecoration(
                                labelText: 'Email',
                              ),
                              validator: emailValidator),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 15, 20, 15),
                          child: TextFormField(
                            controller: phoneControllers[index],
                            decoration: const InputDecoration(
                              labelText: 'Phone',
                            ),
                            validator: phoneValidator,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ElevatedButton(
                                onPressed: () {
                                  fullNameControllers[index].clear();
                                  emailControllers[index].clear();
                                  phoneControllers[index].clear();
                                },
                                style: ButtonStyle(
                                  shape: WidgetStateProperty.all(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  backgroundColor: const WidgetStatePropertyAll(
                                      Colors.purple),
                                ),
                                child: const Text('Clear'),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ElevatedButton(
                                onPressed: () {
                                  bool sameName =
                                      fullNameControllers[index].text ==
                                          selectedFriends[index].name;
                                  bool sameEmail =
                                      emailControllers[index].text ==
                                          selectedFriends[index].email;
                                  bool samePhone =
                                      phoneControllers[index].text ==
                                          selectedFriends[index].phone;
                                  if (!sameName || !sameEmail || !samePhone) {
                                    var friend = Friend(
                                      name: fullNameControllers[index].text,
                                      email: emailControllers[index].text,
                                      phone: phoneControllers[index].text,
                                    );
                                    selectedFriends[index] = friend;
                                    context.read<DataProvider>().addFriend(
                                          friend,
                                        );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        behavior: SnackBarBehavior.floating,
                                        content: Text('Person saved'),
                                        showCloseIcon: true,
                                      ),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        behavior: SnackBarBehavior.floating,
                                        content: Text('Person already saved'),
                                        showCloseIcon: true,
                                      ),
                                    );
                                  }
                                },
                                style: ButtonStyle(
                                  shape: WidgetStateProperty.all(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ),
                                child: const Text('Save Person'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                    'Total Price: ${ticketsToBuy * widget.ticketPrice} BDT'),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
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
                          backgroundColor:
                              const WidgetStatePropertyAll(Colors.red)),
                      child: const Text('Cancel'),
                    ),
                    LoadingButton(
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          // Generate Tickets
                          int successfullyBooked = 0;
                          for (var i = 0; i < ticketsToBuy; i++) {
                            Ticket ticket = Ticket(
                              uid: context.read<DataProvider>().user!.id,
                              eventId: widget.event.id,
                              eventTitle: widget.event.title,
                              validity: widget.event.endDate,
                              availed: false,
                              price: widget.ticketPrice,
                              ticketType: widget.ticketType,
                              imageUrl: widget.event.imageUrl,
                              name: fullNameControllers[i].text,
                              email: emailControllers[i].text,
                              phone: phoneControllers[i].text,
                            );
                            final result = await context
                                .read<DataProvider>()
                                .addTicketToCart(ticket);
                            if (result['status'] == 'success') {
                              successfullyBooked++;
                            }
                          }
                          if (successfullyBooked == ticketsToBuy) {
                            context.pop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                behavior: SnackBarBehavior.floating,
                                content: Text(
                                    'Ticket${ticketsToBuy > 1 ? 's' : ''} booked'),
                                showCloseIcon: true,
                              ),
                            );
                            context.push(CartTabView.routeName);
                          } else if(successfullyBooked != 0) {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: const Text('Opps!'),
                                  content: const Text('Couldn\'t book all tickets'),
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
                          } else{
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                behavior: SnackBarBehavior.floating,
                                content: Text('Couldn\'t book any ticket'),
                                showCloseIcon: true,
                              ),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              behavior: SnackBarBehavior.floating,
                              content: Text('Please fill all the fields'),
                              showCloseIcon: true,
                            ),
                          );
                        }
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
          ),
        ],
      ),
    );
  }
}
