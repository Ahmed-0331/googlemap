import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../services/location_service.dart';
import '../widgets/map_widget.dart';

class LocationTrackerScreen extends StatefulWidget {
  const LocationTrackerScreen({super.key});

  @override
  State<LocationTrackerScreen> createState() =>
      _LocationTrackerScreenState();
}

class _LocationTrackerScreenState extends State<LocationTrackerScreen> {
  GoogleMapController? mapController;
  Timer? timer;

  Marker? marker;
  List<LatLng> points = [];
  Set<Polyline> polylines = {};

  @override
  void initState() {
    super.initState();
    LocationService.requestPermission();
    _startTracking();
  }

  void _startTracking() {
    timer = Timer.periodic(const Duration(seconds: 10), (_) async {
      final position = await LocationService.getCurrentLocation();

      LatLng current =
      LatLng(position.latitude, position.longitude);
      points.add(current);

      marker = Marker(
        markerId: const MarkerId("current"),
        position: current,
        infoWindow: InfoWindow(
          title: "My current location",
          snippet:
          "${position.latitude}, ${position.longitude}",
        ),
      );

      polylines = {
        Polyline(
          polylineId: const PolylineId("route"),
          points: points,
          color: Colors.blue,
          width: 5,
        )
      };

      mapController?.animateCamera(
        CameraUpdate.newLatLng(current),
      );

      setState(() {});
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Real-Time Location Tracker")),
      body: MapWidget(
        marker: marker,
        polylines: polylines,
        onMapCreated: (controller) {
          mapController = controller;
        },
      ),
    );
  }
}
