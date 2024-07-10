class KiUser {
  String id;
  String name;
  String role;
  String email;
  String? profilePicUrl;
  List<String>? wishlistEvents;
  List<String>? following;

  KiUser({
    required this.name,
    required this.role,
    required this.email,
    required this.id,
    this.profilePicUrl,
    this.wishlistEvents,
    this.following,
  });

  Map<String, dynamic> toMap() {
    return {
      'displayName': name,
      'role': role,
      'email': email,
      'wishlistEvents': wishlistEvents,
      'following': following,
    };
  }

  factory KiUser.fromMap(Map<String, dynamic> map,String id) {
    return KiUser(
      id: id,
      name: map['displayName'],
      role: map['role'],
      email: map['email'],
      profilePicUrl: map['profilePicUrl'],
      // wishlistEvents: List<String>.from(map['wishlistEvents']),
      // following: List<String>.from(map['following']),
    );
  }
}
