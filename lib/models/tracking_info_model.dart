import 'package:cloud_firestore/cloud_firestore.dart';

class TrackingInfo {
  final double lat;
  final double lng;
  final double? heading;
  final double? speedKmh;
  final String status;
  final String driverName;
  final String vehiclePlate;
  final DateTime updatedAt;

  TrackingInfo({
    required this.lat,
    required this.lng,
    this.heading,
    this.speedKmh,
    required this.status,
    required this.driverName,
    required this.vehiclePlate,
    required this.updatedAt,
  });

  //Converts the incoming data from the database to a tracking information into a tracking object
  factory TrackingInfo.fromMap(Map<String, dynamic> map) {
    return TrackingInfo(
      lat: (map['lat'] as num).toDouble(),
      lng: (map['lng'] as num).toDouble(),
      heading: (map['heading'] as num?)?.toDouble(),
      speedKmh: (map['speedKmh'] as num?)?.toDouble(),
      status: map['status'] as String? ?? 'unknown',
      driverName: map['driverName'] as String? ?? 'Driver',
      vehiclePlate: map['vehivlePlate'] as String? ?? '',
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
