import 'dart:convert';

class SavedPayment {
  String name;
  String msisdn;
  String id;

  SavedPayment({
    required this.name,
    required this.msisdn,
    required this.id,
  });

  String toJson() {
    return jsonEncode({
      'name': name,
      'msisdn': msisdn,
      'id': id,
    });
  }

  factory SavedPayment.fromJson(String json) {
    Map<String, dynamic> data = jsonDecode(json);
    return SavedPayment(
      name: data['name'],
      msisdn: data['msisdn'],
      id: data['id'],
    );
  }
}
