class Ticket {
  String uid;
  String eventId;
  String ticketType;
  String imageUrl;
  String eventTitle;
  int price;
  bool availed;
  DateTime validity;
  String? name;
  String? email;
  String? phone;
  String? code;
  String? id;
  String? paymentId;
  String? trxId;

  Ticket({
    required this.uid,
    required this.eventId,
    required this.eventTitle,
    required this.validity,
    required this.availed,
    required this.imageUrl,
    required this.price,
    required this.ticketType,
    this.code,
    this.id,
    this.name,
    this.email,
    this.phone,
    this.paymentId,
    this.trxId,
  });

  bool get isIncomplete => name == null || email == null || phone == null;
  bool get isBooked => code != null && id != null;

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'code': code,
      'eventId': eventId,
      'eventTitle': eventTitle,
      'validity': validity,
      'availed': availed,
      'imageUrl': imageUrl,
      'ticketType': ticketType,
      'price': price,
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'trxId': trxId,
      'paymentId': paymentId,
    };
  }

  factory Ticket.fromMap(Map<String, dynamic> map, String? id) {
    return Ticket(
      uid: map['uid'],
      eventId: map['eventId'],
      code: map['code'] ?? '',
      eventTitle: map['eventTitle'],
      validity: map['validity'].toDate(),
      availed: map['availed'],
      imageUrl: map['imageUrl'],
      ticketType: map['ticketType'],
      price: map['price'],
      id: id ?? map['id'],
      name: map['name'],
      email: map['email'],
      phone: map['phone'],
      trxId: map['trxId'],
      paymentId: map['paymentId'],
    );
  }
}
