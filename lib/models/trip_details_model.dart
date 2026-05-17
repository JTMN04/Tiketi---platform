import 'package:tiketi_plan_book_track/models/operator_model.dart';

class TripDetailsModel extends OperatorModel{
  String tripStartTime;
  String tripOrigin;
  String tripDestination;
  String tripDuration;
  String tripStops;
  int availibleSeats;
  double tripPrice;
  
  TripDetailsModel({
    required this.tripStartTime, required this.tripOrigin,
    required this.tripDestination, required this.availibleSeats,
    required this.tripPrice, required this.tripDuration,
    required this.tripStops,
                    
    required super.id,
    required super.operatorName,
    required super.imgUrl,
    required super.busAmenities
  });
}