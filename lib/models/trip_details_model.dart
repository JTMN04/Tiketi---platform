import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tiketi_plan_book_track/models/bus_type_model.dart';
import 'package:tiketi_plan_book_track/models/operator_model.dart';

class TripDetailsModel extends OperatorModel {
  final String tripId;
  final String tripStartTime;
  final String tripOrigin;
  final String tripDestination;
  final String tripDuration;
  final String tripStops;
  String dateOfTravel;
  final int availibleSeats;
  final double tripPrice;
  final String route;

  TripDetailsModel({
    required this.tripId,
    required this.tripStartTime,
    required this.tripOrigin,
    required this.tripDestination,
    required this.dateOfTravel,
    required this.availibleSeats,
    required this.tripPrice,
    required this.tripDuration,
    required this.tripStops,
    required this.route,

    required super.id,
    required super.operatorName,
    required super.imgUrl,
    required super.busAmenities,
    required super.busLayout,
  }) : super(
         phoneNumber: null,
         bio: null,
         email: null,
         website: null,
         rating: null,
         reviews: null,
       );

  //Tranlsate data to Json to upload to database
  Map<String, dynamic> tripDetailsToJson() {
    return {
      'tripId': tripId,
      'tripStartTime': tripStartTime,
      'tripOrigin': tripOrigin,
      'tripDestination': tripDestination,
      'dateOfTravel': dateOfTravel,
      'availibleSeats': availibleSeats,
      'tripPrice': tripPrice,
      'tripDuration': tripDuration,
      'tripStops': tripStops,
      'route': route,
      'id': id,
      'operatorName': operatorName,
      'imgUrl': imgUrl,
      'busAmenities': busAmenities,
      'busLayout': {
        'busName': busLayout.busName,
        'totalSeats': busLayout.totalSeats,
        'rows': busLayout.rows,
        'columns': busLayout.columns,
        'aisleIndices': busLayout.aisleIndices,
      },
    };
  }

  //Translate data from Json for use
  factory TripDetailsModel.fromJson(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    Map<String, dynamic> data = doc.data() ?? {};

    return TripDetailsModel(
      tripId: data['tripId'] ?? '',
      tripStartTime: data['tripStartTime'] ?? '',
      tripOrigin: data['tripOrigin'] ?? '',
      tripDestination: data['tripDestination'] ?? '',
      dateOfTravel: data['dateOfTravel'] ?? '',
      availibleSeats: (data['availibleSeats'] ?? 0) as int,
      tripPrice: (data['tripPrice'] ?? 0.0) as double,
      tripDuration: data['tripDuration'] ?? '',
      tripStops: data['tripStops'] ?? '',
      route: data['route'] ?? '',
      id: data['id'] ?? '',
      operatorName: data['operatorName'] ?? '',
      imgUrl: data['imgUrl'] ?? '',
      busAmenities: List<String>.from(data['busAmenities'] ?? []),
      busLayout: BusLayout.fromMap(data['busLayout'] ?? {}),
    );
  }
}
