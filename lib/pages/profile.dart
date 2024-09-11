import 'package:flutter/material.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:provider/provider.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(children: [
        ListTile(
          title: const Text('Name'),
          subtitle: Text(context.read<DataProvider>().user!.name),
        ),
        ListTile(
          title: const Text('Email'),
          subtitle: Text(context.read<DataProvider>().user!.email),
        ),
        ListTile(
          title: const Text('Phone'),
          subtitle:
              Text(context.read<DataProvider>().user!.phone ?? 'Not Provided'),
        ),
      ]),
    );
  }
}
