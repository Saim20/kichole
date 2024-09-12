import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/pages/profile.dart';

class UserAvatar extends StatelessWidget {
  /// Creates a circular user avatar that will function as button to take the
  /// user to their profile.
  const UserAvatar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
      child: InkWell(
        onTap: () {
          context.push(ProfileView.routeName);
        },
        child: CircleAvatar(
          radius: 21,
          child: Image.asset('assets/images/avatar2.png'),
        ),
      ),
    );
  }
}
