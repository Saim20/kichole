import 'package:kichole/data/categories.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/models/ticket.dart';

List<Event> sampleEvents = List.generate(10, (index) {
  return Event(
    title: 'Panic at the disco',
    category: categories[index % categories.length],
    imageUrl: 'https://picsum.photos/200/300?random=$index',
    latitude: 0.0,
    longitude: 0.0,
    description: 'A fun event with lots of food and drinks',
    host: 'John Doe',
    hostId: '1234',
    id: '1234',
    tickets: 100,
    ticketPrice: 300,
    start: DateTime.now().add(
      const Duration(days: 1),
    ),
    end: DateTime.now().add(
      const Duration(days: 3),
    ),
    refundPolicy: 'No refunds',
    address: '1234, Random Street, Random City',
    dressCode: 'Casual',
    otherTiles: ['Free drinks', 'Free food'],
  );
}, growable: true);

List<Ticket> sampleTickets = [
  Ticket(
    userId: 'sample',
    eventId: 'sample',
    code: 'ABC!123',
    eventTitle: 'Event By Ki Chole',
    expiryDate: DateTime.now().add(
      const Duration(days: 1),
    ),
    availed: false,
    imageUrl: 'https://picsum.photos/200/300',
  ),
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
  ),
];
