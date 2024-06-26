import 'package:flutter/material.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 10, 10, 10),
      child: CircleAvatar(
        radius: 24,
        child: Image.asset('assets/images/avatar2.png'),
      ),
    );
  }
}
