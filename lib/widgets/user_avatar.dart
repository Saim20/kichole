import 'package:flutter/material.dart';

class UserAvatar extends StatelessWidget {
  /// Creates a circular user avatar that will function as button to take the 
  /// user to their profile.
  const UserAvatar({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 10, 10, 10),
      child: CircleAvatar(
        radius: 24,
        child: Image.asset('assets/images/avatar2.png'),
      ),
    );
  }
}
