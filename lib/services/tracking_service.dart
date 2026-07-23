import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tiketi_plan_book_track/models/tracking_info_model.dart';

class TrackingService {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  Stream<TrackingInfo> watchTrip(String tripId) {
    return _firebaseFirestore
        .collection('trackers')
        .doc(tripId)
        .snapshots()
        .where((snapshot) => snapshot.exists)
        .map((snapshot) => TrackingInfo.fromMap(snapshot.data()!));
  }
}
