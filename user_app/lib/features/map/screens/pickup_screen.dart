import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class PickupScreen extends StatefulWidget {
  const PickupScreen({super.key});

  @override
  State<PickupScreen> createState() => _PickupScreenState();
}

class _PickupScreenState extends State<PickupScreen> {
  LatLng? pickupLocation;
  LatLng? dropLocation;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text("Select Locations")),

      body: Stack(
        children: [
          /// 🗺 MAP
          FlutterMap(
            options: MapOptions(
              initialCenter: const LatLng(8.5241, 76.9366), // TVM 📍
              initialZoom: 14,

              onTap: (tapPosition, point) {
                setState(() {
                  if (pickupLocation == null) {
                    pickupLocation = point;
                  } else if (dropLocation == null) {
                    dropLocation = point;
                  } else {
                    /// reset
                    pickupLocation = point;
                    dropLocation = null;
                  }
                });
              },
            ),

            children: [
              /// 🌍 TILE
              TileLayer(
                urlTemplate:
                    "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                subdomains: const ['a', 'b', 'c'],
                userAgentPackageName: 'com.quickmile.userapp',
              ),

              /// 📍 MARKERS
              MarkerLayer(
                markers: [
                  if (pickupLocation != null)
                    Marker(
                      point: pickupLocation!,
                      width: 60,
                      height: 60,
                      child: Icon(Icons.store, color: colors.primary, size: 35),
                    ),

                  if (dropLocation != null)
                    Marker(
                      point: dropLocation!,
                      width: 60,
                      height: 60,
                      child: Icon(
                        Icons.location_on,
                        color: colors.error,
                        size: 35,
                      ),
                    ),
                ],
              ),
            ],
          ),

          /// 📢 TOP INFO
          Positioned(
            top: 20,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: colors.shadow.withOpacity(0.1),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Text(
                pickupLocation == null
                    ? "Tap to select Pickup Location"
                    : dropLocation == null
                    ? "Tap to select Drop Location"
                    : "Locations Selected ✅",
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ),

          /// 🔘 CONFIRM BUTTON
          if (pickupLocation != null && dropLocation != null)
            Positioned(
              bottom: 20,
              left: 16,
              right: 16,
              child: ElevatedButton(
                onPressed: () {
                  /// ✅ RETURN DATA BACK (IMPORTANT FIX)
                  Navigator.pop(context, {
                    "address": "Custom Location",
                    "lat": pickupLocation!.latitude,
                    "lng": pickupLocation!.longitude,

                    /// optional (for future use)
                    "drop_lat": dropLocation!.latitude,
                    "drop_lng": dropLocation!.longitude,
                  });
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text("Confirm Locations"),
              ),
            ),
        ],
      ),
    );
  }
}
