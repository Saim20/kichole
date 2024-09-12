class KiUser {
  String id;
  String name;
  String role;
  String email;
  String? phone;
  String? profilePicUrl;
  String? fcmToken;
  List<String> wishlistEvents;
  List<String> following;

  KiUser({
    required this.name,
    required this.role,
    required this.email,
    required this.id,
    required this.wishlistEvents,
    required this.following,
    required this.fcmToken,
    this.profilePicUrl,
    this.phone,
  });

  Map<String, dynamic> toMap() {
    return {
      'displayName': name,
      'role': role,
      'email': email,
      'wishlistEvents': wishlistEvents,
      'following': following,
      'fcmToken': fcmToken,
      'profilePictureURL': profilePicUrl,
      'phone': phone,
      'id': id,
    };
  }

  factory KiUser.fromMap(Map<String, dynamic> map, String id) {
    return KiUser(
      id: id,
      name: map['displayName'],
      role: map['role'],
      email: map['email'],
      profilePicUrl: map['profilePictureURL'],
      wishlistEvents: map['wishlistEvents'] == null
          ? []
          : List<String>.from(map['wishlistEvents']),
      following:
          map['following'] == null ? [] : List<String>.from(map['following']),
      fcmToken: map['fcmToken'],
      phone: map['phone'],
    );
  }
}
