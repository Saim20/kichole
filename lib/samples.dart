import 'package:kichole/data/categories.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/models/ticket.dart';

List<Event> sampleEvents = [
  Event(
    title: 'Straight Out of Mohammadpur',
    category: 'Events',
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2F1.png?alt=media&token=18c9279d-e34d-4f6a-98a2-395f7a04055e',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'VIP': (300, 100),
      'Regular': (200, 400),
    },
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
  ),
  Event(
    title: 'Discover Khelo Dhaka',
    category: 'Events',
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2F4.png?alt=media&token=03f1148f-3d38-4ebb-b1b3-3a1659587743',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'VIP': (300, 100),
      'Regular': (200, 400),
    },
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
  ),
  Event(
    title: 'Food and Wellness Festival',
    category: 'Events',
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2F5.png?alt=media&token=6cc70bae-7d80-4fa2-a538-348ff45b2a0d',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'VIP': (300, 100),
      'Regular': (200, 400),
    },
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
  ),
  Event(
    title: 'Gorur Haat',
    category: 'Events',
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2F2.png?alt=media&token=c740c0b1-5678-4b19-80b9-f1ce0667e886',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'VIP': (300, 100),
      'Regular': (200, 400),
    },
    start: DateTime.now().add(
      const Duration(days: 1),
    ),
    end: DateTime.now().add(
      const Duration(days: 3),
    ),
    refundPolicy: 'No refunds',
    address: '1234, Random Street, Random City',
    dressCode: 'Casual',
    otherTiles: ['No Smoking'],
  ),
  Event(
    title: 'Let\'s Vibe',
    category: categories[0],
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2F433214520_386326360973923_1279580870471626491_n.jpg?alt=media&token=bec73547-60ff-4721-a206-f116616b94c9',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'Free drinks'
          'VIP': (300, 100),
      'Regular': (200, 400),
    },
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
  ),
  Event(
    title: 'Rock Rhythm 4.0',
    category: categories[0],
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2FConcert%202.jpg?alt=media&token=7603911a-36bb-4b48-a509-39c1081c4b4d',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'VIP': (300, 100),
      'Regular': (200, 400),
    },
    start: DateTime.now().add(
      const Duration(days: 1),
    ),
    end: DateTime.now().add(
      const Duration(days: 3),
    ),
    refundPolicy: 'No refunds',
    address: '1234, Random Street, Random City',
    dressCode: 'Casual',
    otherTiles: ['Free food'],
  ),
  Event(
    title: 'Recollected Swaran',
    category: categories[1],
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2FArt%201.png?alt=media&token=9fa11c8f-68a5-462e-8c68-abba3b3834e0',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'VIP': (300, 100),
      'Regular': (200, 400),
    },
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
  ),
  Event(
    title: 'Shob Kota Janala Khule Dao Na',
    category: categories[1],
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2FArt%202.png?alt=media&token=a1f294e3-9d01-4dfb-b2a4-2bd94f0ba0c5',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'VIP': (300, 100),
      'Regular': (200, 400),
    },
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
  ),
  Event(
    title: 'Churi Mela & Fashion Expo',
    category: categories[3],
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2FFashion%201.jpg?alt=media&token=c1e7bb11-b727-44bd-90a3-ee94c20b6fb5',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'VIP': (300, 100),
      'Regular': (200, 400),
    },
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
  ),
  Event(
    title: 'Sehri Under The Stars',
    category: categories[3],
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2FFashion%202.jpg?alt=media&token=610080d6-78b6-494d-8e79-484da03445cb',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'VIP': (300, 100),
      'Regular': (200, 400),
    },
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
  ),
  Event(
    title: 'A Quiet Place: Day One',
    category: categories[2],
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2FMovies%201.jpg?alt=media&token=b5a922cc-13ea-4b7f-8f7e-89539d1cdf23',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'VIP': (300, 100),
      'Regular': (200, 400),
    },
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
  ),
  Event(
    title: 'Mr and Mrs Mahi',
    category: categories[2],
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2FMovies%202.jpg?alt=media&token=41278f74-2a27-431d-9371-5b1598ade691',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'VIP': (300, 100),
      'Regular': (200, 400),
    },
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
  ),
  Event(
    title: 'Arka Fashion Week',
    category: 'Events',
    imageUrl:
        'https://firebasestorage.googleapis.com/v0/b/ki-chole-17edf.appspot.com/o/samples%2F6.png?alt=media&token=d8cfb1d6-3fb5-4ec5-bd7e-056b5340559a',
    latitude: 0.0,
    longitude: 0.0,
    description:
        'The best comedy show in town is back! Get ready to laugh your heart out with the best comedians in the country.',
    hostId: '1234',
    id: '1234',
    ticketData: {
      'VIP': (300, 100),
      'Regular': (200, 400),
    },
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
  ),
];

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
