class OperatorModel {
  final String id;
  final String operatorName;
  final String imgUrl;
  final double? rating;
  final int? reviews;
  final List<String> busAmenities;

  OperatorModel({
    required this.operatorName, 
    required this.imgUrl, 
    this.rating, 
    this.reviews, 
    required this.busAmenities, 
    required this.id
  });


}