import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapWidget extends StatelessWidget {
  final Marker? marker;
  final Set<Polyline> polylines;
  final Function(GoogleMapController) onMapCreated;

  const MapWidget({
    super.key,
    required this.marker,
    required this.polylines,
    required this.onMapCreated,
  });

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      initialCameraPosition: const CameraPosition(
        target: LatLng(23.8103, 90.4125),
        zoom: 15,
      ),
      myLocationEnabled: true,
      markers: marker != null ? {marker!} : {},
      polylines: polylines,
      onMapCreated: onMapCreated,
    );
  }
}

