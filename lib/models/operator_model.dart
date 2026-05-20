import 'package:tiketi_plan_book_track/models/bus_type_model.dart';

class OperatorModel {
  final String id;
  final String operatorName;
  final String imgUrl;
  final double? rating;
  final int? reviews;
  final List<String> busAmenities;
  final BusLayout busLayout;

  OperatorModel({
    required this.operatorName, 
    required this.imgUrl, 
    required this.busAmenities, 
    required this.id,
    required this.busLayout,
    this.rating, 
    this.reviews,
  });
}