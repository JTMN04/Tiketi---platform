import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart' as latlong;
import 'package:tiketi_plan_book_track/models/tracking_info_model.dart';
import 'package:tiketi_plan_book_track/services/tracking_service.dart';

class TrackingScreen extends StatefulWidget {
  final String tripId;

  const TrackingScreen({super.key, required this.tripId});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  final TrackingService _trackingService = TrackingService();
  final MapController _mapController = MapController();
  late final Stream<TrackingInfo> _trackingStream;
  bool _mapReady = false;
  latlong.LatLng? _pendingCenter;

  void _onMapReady() {
    _mapReady = true;
    if (_pendingCenter != null) {
      _mapController.move(_pendingCenter!, _mapController.camera.zoom);
      _pendingCenter = null;
    }
  }

  void _updateMapCenter(latlong.LatLng position) {
    if (_mapReady) {
      _mapController.move(position, _mapController.camera.zoom);
    } else {
      _pendingCenter = position;
    }
  }

  @override
  void initState() {
    super.initState();
    _trackingStream = _trackingService.watchTrip(widget.tripId);
  }

  @override
  void dispose() {
    _mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8f9fa),
      body: Stack(
        children: [
          StreamBuilder<TrackingInfo>(
            stream: _trackingStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }
              if (!snapshot.hasData) {
                return Center(
                  child: Text(
                    'There is no tracking data available at the moment.\nPlease choose another trip or try again later',
                  ),
                );
              }

              final info = snapshot.data!;
              final position = latlong.LatLng(info.lat, info.lng);
              _updateMapCenter(position);

              return FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: position,
                  initialZoom: 15,
                  onMapReady: _onMapReady,
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName:
                        'com.zambezidigital.tiketi_plan_book_track',
                  ),
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: position,
                        width: 44,
                        height: 44,
                        child: GestureDetector(
                          onTap: () {
                            _showLocationBottomSheep(context, info);
                          },
                          child: const Icon(
                            Icons.location_pin,
                            color: Colors.red,
                            size: 40,
                          ),
                        ),
                      ),
                    ],
                  ),
                  RichAttributionWidget(
                    attributions: [
                      TextSourceAttribution('OpenStreetMap contributors'),
                    ],
                  ),
                ],
              );
            },
          ),
          Positioned(
            left: 5,
            top: 50,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_outlined,
                color: Colors.black,
                size: 26,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void _showLocationBottomSheep(BuildContext context, TrackingInfo info) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) => LocationDetailsSheet(),
  );
}

class LocationDetailsSheet extends StatelessWidget {
  const LocationDetailsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ariving in Lusaka 12 minutes',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Status: En route',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(color: Color(0xFF1C3D6E), fontSize: 16),
              ),
            ),
            SizedBox(height: 8),
            LinearProgressIndicator(),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 8,
              children: [
                Container(
                  height: 55,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      spacing: 4,
                      children: [
                        Icon(Icons.call_outlined),
                        Text(
                          'Call Operator',
                          style: GoogleFonts.plusJakartaSans(
                            textStyle: TextStyle(
                              color: Color(0xFF1C3D6E),
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  height: 55,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      spacing: 4,
                      children: [
                        Icon(Icons.share_outlined),
                        Text(
                          'Share Your Location',
                          style: GoogleFonts.plusJakartaSans(
                            textStyle: TextStyle(
                              color: Color(0xFF1C3D6E),
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
