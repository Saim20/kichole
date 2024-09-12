import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:provider/provider.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  static const String routeName = '/profile';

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
      body: ListView(
        children: [
          CircleAvatar(
            radius: 50,
            child: context.read<DataProvider>().user!.profilePicUrl != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: CachedNetworkImage(
                        imageUrl:
                            context.read<DataProvider>().user!.profilePicUrl!),
                  )
                : Image.asset('assets/images/avatar2.png'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    ListTile(
                      title: const Text('Name'),
                      subtitle: Text(context.read<DataProvider>().user!.name),
                    ),
                    const Divider(),
                    ListTile(
                      title: const Text('Email'),
                      subtitle: Text(context.read<DataProvider>().user!.email),
                      trailing: IconButton(
                        icon: const Icon(Icons.copy),
                        onPressed: () async {
                          await Clipboard.setData(ClipboardData(
                              text: context.read<DataProvider>().user!.email));
                        },
                      ),
                    ),
                    const Divider(),
                    ListTile(
                      title: const Text('Phone'),
                      subtitle: Text(context.read<DataProvider>().user!.phone ??
                          'Not Provided'),
                      trailing: context.read<DataProvider>().user!.phone == null
                          ? null
                          : IconButton(
                              icon: const Icon(Icons.copy),
                              onPressed: () async {
                                await Clipboard.setData(
                                  ClipboardData(
                                    text: context
                                        .read<DataProvider>()
                                        .user!
                                        .phone!,
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
