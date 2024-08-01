import 'package:flutter/material.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:provider/provider.dart';

Row actionsRow(Event event, BuildContext context) {
  return Row(
    children: [
      IconButton(
        onPressed: () {
          context.read<DataProvider>().toggleWishList(event);
        },
        icon: Icon(context.watch<DataProvider>().isLiked(event)
            ? Icons.favorite
            : Icons.favorite_border),
        style: const ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(Colors.black),
          foregroundColor: WidgetStatePropertyAll(Colors.white),
        ),
      ),
      const SizedBox(width: 10),
      IconButton(
        onPressed: () {},
        icon: const Icon(Icons.share),
        style: const ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(Colors.black),
          foregroundColor: WidgetStatePropertyAll(Colors.white),
        ),
      ),
    ],
  );
}
