import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:wasalny/core/constants/app_constants.dart';

class MapViewPage extends StatefulWidget {
  const MapViewPage({super.key});

  @override
  State<MapViewPage> createState() => _MapViewPageState();
}

class _MapViewPageState extends State<MapViewPage> {
  GoogleMapController? _mapController;
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};

  static const LatLng _initialPosition = LatLng(
    AppConstants.egyptCenterLat,
    AppConstants.egyptCenterLng,
  );

  @override
  void initState() {
    super.initState();
    _addDemoMarkers();
  }

  void _addDemoMarkers() {
    _markers.add(
      const Marker(
        markerId: MarkerId('current'),
        position: LatLng(30.0444, 31.2357),
        infoWindow: InfoWindow(title: 'موقعك الحالي'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
    );

    _markers.add(
      const Marker(
        markerId: MarkerId('destination'),
        position: LatLng(30.0625, 31.2500),
        infoWindow: InfoWindow(title: 'الوجهة'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ),
    );

    // Demo route polyline
    _polylines.add(
      const Polyline(
        polylineId: PolylineId('route1'),
        color: Color(0xFF2E7D32),
        width: 5,
        points: [
          LatLng(30.0444, 31.2357),
          LatLng(30.0500, 31.2400),
          LatLng(30.0550, 31.2450),
          LatLng(30.0625, 31.2500),
        ],
      ),
    );
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('الخريطة'),
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: () {
              // TODO: Go to current location
              _mapController?.animateCamera(
                CameraUpdate.newLatLng(_initialPosition),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.layers),
            onPressed: () {
              // TODO: Change map type
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: const CameraPosition(
              target: _initialPosition,
              zoom: AppConstants.defaultMapZoom,
            ),
            markers: _markers,
            polylines: _polylines,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            compassEnabled: true,
            mapToolbarEnabled: false,
            zoomControlsEnabled: false,
          ),

          // Legend
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'دليل الخريطة',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildLegendItem(
                          color: const Color(0xFF2196F3),
                          label: 'موقعك',
                        ),
                        _buildLegendItem(
                          color: const Color(0xFFF44336),
                          label: 'الوجهة',
                        ),
                        _buildLegendItem(
                          color: const Color(0xFF2E7D32),
                          label: 'المسار',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _mapController?.animateCamera(
            CameraUpdate.newLatLng(_initialPosition),
          );
        },
        child: const Icon(Icons.my_location),
      ),
    );
  }

  Widget _buildLegendItem({
    required Color color,
    required String label,
  }) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
