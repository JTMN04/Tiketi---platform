import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tiketi_plan_book_track/data/operator_mockup_data.dart';
import 'package:tiketi_plan_book_track/models/operator_model.dart';

class FirestoreService {
  //Write operators to the database
  static Future<void> addOperators() async {
    CollectionReference busOperators = FirebaseFirestore.instance.collection('busOperators');

    for(OperatorModel operator in mockOperators) {
      try{
        print('Starting upload of operator data to firestore');

        await busOperators.
        doc(operator.id).
        set(operator.toJson());

        print('Successfully uploaded ${operator.operatorName} details');
      } catch (e) {
        print('Error Uploading to firestore: $e');
      }
    }
  }
}