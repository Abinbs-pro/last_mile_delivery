import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

class DeliveryMap extends StatefulWidget {
  const DeliveryMap({super.key});

  @override
  State<DeliveryMap> createState() => _DeliveryMapState();
}

class _DeliveryMapState extends State<DeliveryMap> {
  LatLng? currentLocation;

  /// Example locations
  LatLng riderLocation = const LatLng(8.8932, 76.6141);
  LatLng dropLocation = const LatLng(8.8950, 76.6160);

  @override
  void initState() {
    super.initState();
    getLocation();
  }

  Future<void> getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      currentLocation = LatLng(position.latitude, position.longitude);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (currentLocation == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Delivery Tracking")),

      body: FlutterMap(
        options: MapOptions(initialCenter: currentLocation!, initialZoom: 15),

        children: [
          /// MAP TILES
          TileLayer(
            urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
            subdomains: const ['a', 'b', 'c'],
            userAgentPackageName: 'com.quickmile.userapp',
          ),

          /// MARKERS
          MarkerLayer(
            markers: [
              /// USER
              Marker(
                point: currentLocation!,
                width: 60,
                height: 60,
                child: const Icon(
                  Icons.person_pin_circle,
                  size: 40,
                  color: Colors.blue,
                ),
              ),

              /// RIDER
              Marker(
                point: riderLocation,
                width: 60,
                height: 60,
                child: const Icon(
                  Icons.motorcycle,
                  size: 40,
                  color: Colors.green,
                ),
              ),

              /// DROP LOCATION
              Marker(
                point: dropLocation,
                width: 60,
                height: 60,
                child: const Icon(
                  Icons.location_on,
                  size: 40,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),

      /// DELIVERY INFO PANEL
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        height: 160,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Order #QM1023",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Row(
              children: [
                Icon(Icons.store),
                SizedBox(width: 8),
                Text("Pickup: City Mall"),
              ],
            ),

            SizedBox(height: 5),

            Row(
              children: [
                Icon(Icons.flag),
                SizedBox(width: 8),
                Text("Drop: Green Park"),
              ],
            ),

            SizedBox(height: 10),

            Row(
              children: [
                Icon(Icons.motorcycle, color: Colors.green),
                SizedBox(width: 8),
                Text("Rider is on the way"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
