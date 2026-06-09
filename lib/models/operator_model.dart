import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tiketi_plan_book_track/models/bus_type_model.dart';

class OperatorModel {
  final String id;
  final String operatorName;
  final String imgUrl;
  final double? rating;
  final int? reviews;
  final List<String> busAmenities;
  final BusLayout busLayout;
  final String bio;
  final String phoneNumber;
  final String? email;
  final String? website;

  OperatorModel({
    required this.operatorName, 
    required this.imgUrl, 
    required this.busAmenities, 
    required this.id,
    required this.busLayout,
    required this.bio,
    required this.phoneNumber,
    this.email,
    this.website,
    this.rating, 
    this.reviews,
  });

  //convert to json for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'operatorName': operatorName,
      'imgUrl': imgUrl,
      'rating': rating,
      'reviews': reviews,
      'busAmenities': busAmenities,
      'busLayout': busLayout.toMap(),
      'bio': bio,
      'phoneNumber': phoneNumber,
      'email': email,
      'website': website
    };
  }

  //Convertig json from database to operator object
  factory OperatorModel.fromJson(DocumentSnapshot doc) {
    
    return OperatorModel(
      operatorName: doc['operatorName'] ?? '', 
      imgUrl: doc['imgUrl'] ?? '', 
      busAmenities: List<String>.from(doc['busAmenities'] ?? []), 
      id: doc.id, 
      busLayout: BusLayout.fromMap(doc['busLayout'] ?? {}), 
      bio: doc['bio'] ?? '', 
      phoneNumber: doc['phoneNumber'],
      email: doc['email'] ?? '',
      website: doc['website'] ?? '',
      rating: doc['rating'] ?? 0.0,
      reviews: doc['reviews'] ?? 0,
    );
  }
}