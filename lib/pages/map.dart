import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';
import 'package:kichole/models/event.dart';
import 'package:kichole/pages/event_details.dart';
import 'package:kichole/services/data_provider.dart';
import 'package:kichole/services/location_provider.dart';
import 'package:kichole/widgets/event_card.dart';
import 'package:provider/provider.dart';
import 'package:latlong2/latlong.dart';

class MapView extends StatefulWidget {
  static const String routeName = '/map';

  const MapView({super.key});

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  @override
  void initState() {
    context.read<LocationProvider>().getLocation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (context.watch<LocationProvider>().position == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
    List<Event> events = context.watch<DataProvider>().getNearbyEvents(15000);
    return Scaffold(
      body: Stack(
        alignment: AlignmentDirectional.bottomCenter,
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: LatLng(
                context.read<LocationProvider>().position!.latitude,
                context.read<LocationProvider>().position!.longitude,
              ),
              initialZoom: 13.5,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.app',
              ),
              MarkerLayer(markers: [
                Marker(
                  point: LatLng(
                    context.read<LocationProvider>().position!.latitude,
                    context.read<LocationProvider>().position!.longitude,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.white,
                      border: Border.all(color: Colors.blue, width: 3),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(3),
                      child: CircleAvatar(
                        backgroundColor: Colors.blue,
                        radius: 10,
                      ),
                    ),
                  ),
                ),
                ...events.map((e) {
                  return Marker(
                    point: LatLng(e.latitude, e.longitude),
                    child: GestureDetector(
                      onTap: () {
                        context.push(EventDetailsView.routeName, extra: e);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.white,
                          border: Border.all(color: Colors.green, width: 3),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(3),
                          child: CircleAvatar(
                            backgroundColor: Colors.green,
                            radius: 10,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ]),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: SizedBox(
              height: 180,
              child: ListView(
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                children: events.map((e) {
                  return EventCard(event: e, details: true);
                }).toList(),
              ),
            ),
          )
        ],
      ),
    );
  }
}
