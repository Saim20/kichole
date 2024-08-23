import 'dart:convert';

class Friend {
  String name;
  String email;
  String phone;

  Friend({required this.name, required this.email, required this.phone});

  factory Friend.fromJson(String json) {
    Map<String, dynamic> map = jsonDecode(json);
    return Friend(
      name: map['name'],
      email: map['email'],
      phone: map['phone'],
    );
  }

  String toJson() {
    return jsonEncode({
      'name': name,
      'email': email,
      'phone': phone,
    });
  }

}
