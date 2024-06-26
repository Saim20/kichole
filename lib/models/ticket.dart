class Ticket {
  String userId;
  String eventId;
  String code;
  int price;
  String type;
  String imageUrl;
  String eventTitle;
  bool availed;
  DateTime expiryDate;

  Ticket({
    required this.userId,
    required this.eventId,
    required this.code,
    required this.eventTitle,
    required this.expiryDate,
    required this.availed,
    required this.imageUrl,
    required this.price,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'eventId': eventId,
      'code': code,
      'eventTitle': eventTitle,
      'expiryDate': expiryDate,
      'availed': availed,
      'imageUrl': imageUrl,
      'type': type,
      'price': price,
    };
  }

  factory Ticket.fromMap(Map<String, dynamic> map) {
    return Ticket(
      userId: map['userId'],
      eventId: map['eventId'],
      code: map['code'],
      eventTitle: map['eventTitle'],
      expiryDate: map['expiryDate'].toDate(),
      availed: map['availed'],
      imageUrl: map['imageUrl'],
      type: map['type'],
      price: map['price'],
    );
  }
}
