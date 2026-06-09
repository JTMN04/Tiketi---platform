import 'package:tiketi_plan_book_track/models/operator_model.dart';

class TripDetailsModel extends OperatorModel{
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
    required super.bio,
    required super.phoneNumber,
    super.email,
    super.website,
    super.rating,
    super.reviews,
  });
}