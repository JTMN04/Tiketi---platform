import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tiketi_plan_book_track/data/operator_mockup_data.dart';
import 'package:tiketi_plan_book_track/models/operator_model.dart';

class FirestoreService {
  //Write operators to the database
  static Future<void> addOperators() async {
    CollectionReference busOperators = FirebaseFirestore.instance.collection(
      'busOperators',
    );

    for (OperatorModel operator in mockOperators) {
      try {
        print('Starting upload of operator data to firestore');

        await busOperators.doc(operator.id).set(operator.toJson());

        print('Successfully uploaded ${operator.operatorName} details');
      } catch (e) {
        print('Error Uploading to firestore: $e');
      }
    }
  }

  //Write user details to the database
  static Future<void> addUserDetails({
    required Map<String, dynamic> detail,
    required String uid,
  }) async {
    //UID is the user specific id
    CollectionReference users = FirebaseFirestore.instance.collection('users');

    try {
      await users.doc(uid).set(detail);
      print('added to database');
    } catch (e) {
      print('Error uploading user details$e');
    }
  }
}
