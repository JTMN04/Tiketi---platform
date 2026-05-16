import 'package:tiketi_plan_book_track/models/operator_model.dart';

class TripDetailsModel extends OperatorModel{
  String tripStartTime;
  String tripOrigin;
  String tripDestination;
  int availibleSeats;
  int tripPrice;
  
  TripDetailsModel({required this.tripStartTime, required this.tripOrigin,
                    required this.tripDestination, required this.availibleSeats,
                    required this.tripPrice,
                    
                    required super.id,
                    required super.operatorName,
                    required super.imgUrl,
                    required super.busAmenities});
}