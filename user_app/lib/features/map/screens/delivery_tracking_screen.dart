import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class DeliveryTrackingScreen extends StatelessWidget {
  final LatLng pickup;
  final LatLng drop;

  const DeliveryTrackingScreen({
    super.key,
    required this.pickup,
    required this.drop,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Delivery Tracking")),

      body: Stack(
        children: [
          /// MAP
          FlutterMap(
            options: MapOptions(initialCenter: pickup, initialZoom: 14),

            children: [
              /// MAP TILE
              TileLayer(
                urlTemplate:
                    "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                subdomains: const ['a', 'b', 'c'],
                userAgentPackageName: 'com.quickmile.userapp',
              ),

              /// ROUTE LINE (Pickup → Drop)
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: [pickup, drop],
                    strokeWidth: 4,
                    color: Colors.blue,
                  ),
                ],
              ),

              /// MARKERS
              MarkerLayer(
                markers: [
                  /// PICKUP
                  Marker(
                    point: pickup,
                    width: 60,
                    height: 60,
                    child: const Icon(
                      Icons.store,
                      color: Colors.orange,
                      size: 35,
                    ),
                  ),

                  /// DROP
                  Marker(
                    point: drop,
                    width: 60,
                    height: 60,
                    child: const Icon(
                      Icons.location_on,
                      color: Colors.red,
                      size: 35,
                    ),
                  ),
                ],
              ),
            ],
          ),

          /// BOTTOM INFO PANEL
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 170,
              padding: const EdgeInsets.all(20),

              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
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
                      Icon(Icons.store, color: Colors.orange),
                      SizedBox(width: 8),
                      Text("Pickup Location"),
                    ],
                  ),

                  SizedBox(height: 5),

                  Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.red),
                      SizedBox(width: 8),
                      Text("Drop Location"),
                    ],
                  ),

                  SizedBox(height: 10),

                  Row(
                    children: [
                      Icon(Icons.motorcycle, color: Colors.green),
                      SizedBox(width: 8),
                      Text("Rider on the way"),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
