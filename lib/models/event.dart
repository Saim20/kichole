import 'dart:convert';

import 'package:kichole/helpers/location.dart';

class Event {
  String title;
  String category;
  String imageUrl;
  String id;
  String hostId;
  String host;
  int? likes;
  Map<String, (int price, int limit)>? ticketData;
  double latitude;
  double longitude;
  String description;
  String address;
  String refundPolicy;
  String? dressCode;
  String discountType;
  int discountAmount;
  List<String> otherTiles;
  DateTime startDate;
  DateTime endDate;

  Event({
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.id,
    required this.hostId,
    required this.host,
    required this.otherTiles,
    required this.latitude,
    required this.longitude,
    required this.description,
    required this.refundPolicy,
    required this.address,
    required this.startDate,
    required this.endDate,
    required this.ticketData,
    this.discountType = 'none',
    this.discountAmount = 0,
    this.dressCode,
    this.likes,
  });

  String toJson() {
    return jsonEncode(toMap());
  }

  factory Event.fromJson(String json) {
    Map<String, dynamic> map = jsonDecode(json);
    return Event.fromJsonMap(map);
  }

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
      'id': id,
      'title': title,
      'category': category,
      'latitude': latitude,
      'longitude': longitude,
      'description': description,
      'hostId': hostId,
      'host': host,
      'startDate': startDate.toString(),
      'endDate': endDate.toString(),
      'imageURL': imageUrl,
      'refundPolicy': refundPolicy,
      'address': address,
      'dressCode': dressCode,
      'otherTiles': otherTiles,
      'likes': likes,
      'tickets': ticketDataList,
      'discountType': discountType,
      'discountAmount': discountAmount,
    };
  }

  factory Event.fromMap(Map<String, dynamic> map, String id) {
    Map<String, (int price, int limit)> ticketData = {};
    List<dynamic> ticketDataList = map['tickets'];
    for (var element in ticketDataList) {
      Map<String, dynamic> ticketDataMap = element;
      ticketData[ticketDataMap['ticketType']] =
          (ticketDataMap['price'], ticketDataMap['totalAvailable']);
    }
    return Event(
      id: id,
      title: map['title'],
      category: map['category'],
      imageUrl: map['imageURL'],
      latitude: map['latitude'] ?? 0,
      longitude: map['longitude'] ?? 0,
      description: map['description'],
      hostId: map['hostId'],
      host: map['host'],
      refundPolicy: map['refundPolicy'] ?? 'No refund applicable',
      address: map['address'],
      startDate: map['startDate'].toDate(),
      endDate: map['endDate'].toDate(),
      dressCode: map['dressCode'],
      otherTiles:
          map['otherTiles'] == null ? [] : List<String>.from(map['otherTiles']),
      likes: map['likes'],
      ticketData: ticketData,
      discountType: map['discountType'] ?? 'none',
      discountAmount: map['discountAmount'] ?? 0,
    );
  }

  factory Event.fromJsonMap(Map<String, dynamic> map) {
    Map<String, (int price, int limit)> ticketData = {};
    List<dynamic> ticketDataList = map['tickets'];
    for (var element in ticketDataList) {
      Map<String, dynamic> ticketDataMap = jsonDecode(element);
      ticketData[ticketDataMap['type']] =
          (ticketDataMap['price'], ticketDataMap['total']);
    }
    return Event(
      id: map['id'],
      title: map['title'],
      category: map['category'],
      imageUrl: map['imageURL'],
      latitude: map['latitude'],
      longitude: map['longitude'],
      description: map['description'],
      hostId: map['hostId'],
      host: map['host'],
      refundPolicy: map['refundPolicy'],
      address: map['address'],
      startDate: DateTime.parse(map['startDate']),
      endDate: DateTime.parse(map['endDate']),
      dressCode: map['dressCode'],
      otherTiles:
          map['otherTiles'] == null ? [] : List<String>.from(map['otherTiles']),
      likes: map['likes'],
      ticketData: ticketData,
      discountType: map['discountType'] ?? 'none',
      discountAmount: map['discountAmount'] ?? 0,
    );
  }

  double distanceToPointInKm(double lat, double long) {
    // assert(latitude != null);
    // assert(longitude != null);
    return distanceBetweenInKm(latitude, longitude, lat, long);
  }
}
