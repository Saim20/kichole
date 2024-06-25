class Event {
  String title;
  String category;
  String imageUrl;
  int tickets;
  String id;
  int? ticketPrice;
  int? likes;
  double? latitude;
  double? longitude;
  String? description;
  String? address;
  String? refundPolicy;
  String? host;
  String? hostId;
  String? dressCode;
  List<String> otherTiles;
  DateTime? start;
  DateTime? end;

  Event({
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.id,
    required this.tickets,
    this.latitude,
    this.longitude,
    this.description,
    this.host,
    this.hostId,
    this.ticketPrice,
    this.refundPolicy,
    this.address,
    this.start,
    this.end,
    this.dressCode,
    this.otherTiles = const [],
    this.likes,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'latitude': latitude,
      'longitude': longitude,
      'description': description,
      'host': host,
      'hostId': hostId,
      'startDate': start,
      'endDate': end,
      'imageUrl': imageUrl,
      'price': ticketPrice,
      'refundPolicy': refundPolicy,
      'address': address,
      'dressCode': dressCode,
      'otherTiles': otherTiles,
      'likes': likes,
    };
  }

  factory Event.fromMap(Map<String, dynamic> map, String id, int tickets) {
    return Event(
      tickets: tickets,
      id: id,
      title: map['title'],
      category: map['category'],
      imageUrl: map['imageUrl'],
      latitude: map['latitude'],
      longitude: map['longitude'],
      description: map['description'],
      host: map['host'],
      hostId: map['hostId'],
      ticketPrice: map['price'],
      refundPolicy: map['refundPolicy'],
      address: map['address'],
      start: map['date'].toDate(),
      end: map['endDate'].toDate(),
      dressCode: map['dressCode'],
      otherTiles: List<String>.from(map['otherTiles']),
      likes: map['likes'],
    );
  }

  factory Event.fromRtdbMap(Map<String, dynamic> map, String id) {
    return Event(
      id: id,
      title: map['title'],
      category: map['category'],
      imageUrl: map['imageUrl'],
      tickets: map['tickets'],
    );
  }
}
