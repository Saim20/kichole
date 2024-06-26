class Event {
  String title;
  String category;
  String imageUrl;
  String id;
  int? likes;
  Map<String, (int price, int limit)>? ticketData;
  double? latitude;
  double? longitude;
  String? description;
  String? address;
  String? refundPolicy;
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
    this.latitude,
    this.longitude,
    this.description,
    this.hostId,
    this.refundPolicy,
    this.address,
    this.start,
    this.end,
    this.dressCode,
    this.otherTiles = const [],
    this.likes,
    this.ticketData,
  });

  Map<String, dynamic> toMap() {
    List<String> ticketDataList = [];
    if (ticketData != null) {
      ticketData!.forEach((key, value) {
        String priceJson = '{';
        priceJson += '"type": "$key",';
        priceJson += '"price": ${value.$1},';
        priceJson += '"total": ${value.$2}';
        priceJson += '}';
        ticketDataList.add(priceJson);
      });
    }
    return {
      'title': title,
      'category': category,
      'latitude': latitude,
      'longitude': longitude,
      'description': description,
      'hostId': hostId,
      'startDate': start,
      'endDate': end,
      'imageUrl': imageUrl,
      'refundPolicy': refundPolicy,
      'address': address,
      'dressCode': dressCode,
      'otherTiles': otherTiles,
      'likes': likes,
      'ticketData': ticketDataList,
    };
  }

  factory Event.fromMap(Map<String, dynamic> map, String id, int tickets) {
    Map<String, (int price, int limit)> ticketData = {};
    List<dynamic> ticketDataList = map['ticketData'];
    ticketDataList.forEach((element) {
      Map<String, dynamic> ticketDataMap = element;
      ticketData[ticketDataMap['type']] = (ticketDataMap['price'], ticketDataMap['total']);
    });
    return Event(
      id: id,
      title: map['title'],
      category: map['category'],
      imageUrl: map['imageUrl'],
      latitude: map['latitude'],
      longitude: map['longitude'],
      description: map['description'],
      hostId: map['hostId'],
      refundPolicy: map['refundPolicy'],
      address: map['address'],
      start: map['date'].toDate(),
      end: map['endDate'].toDate(),
      dressCode: map['dressCode'],
      otherTiles: List<String>.from(map['otherTiles']),
      likes: map['likes'],
      ticketData: ticketData,
    );
  }

  factory Event.fromRtdbObject(dynamic object, String id) {
    return Event(
      id: id,
      title: object['title'],
      category: object['category'],
      imageUrl: object['imageUrl'],
    );
  }
}
