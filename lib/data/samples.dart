import 'package:kichole/data/categories.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/models/ticket.dart';

List<Ticket> sampleTickets = [
  Ticket(
    userId: 'sample2',
    eventId: 'sample2',
    code: 'ZSD#124',
    eventTitle: 'Panic at the disco',
    expiryDate: DateTime.now().subtract(
      const Duration(days: 1),
    ),
    availed: true,
    imageUrl: 'https://picsum.photos/200/301',
    type: 'VIP',
    price: 300,
  ),
  Ticket(
    userId: 'sample3',
    eventId: 'sample3',
    code: 'QWE@123',
    eventTitle: 'Event By Ki Chole',
    expiryDate: DateTime.now().add(
      const Duration(days: 1),
    ),
    availed: true,
    imageUrl: 'https://picsum.photos/600/300',
    type: 'VIP',
    price: 300,
  ),
  Ticket(
    userId: 'sample4',
    eventId: 'sample4',
    code: 'QWFW123',
    eventTitle: 'Event By Ki Chole',
    expiryDate: DateTime.now().subtract(
      const Duration(days: 2),
    ),
    availed: true,
    imageUrl: 'https://picsum.photos/100/300',
    type: 'VIP',
    price: 300,
  ),
];
