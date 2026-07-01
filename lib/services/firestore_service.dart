import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tiketi_plan_book_track/models/passengers_model.dart';

class FirestoreService {
  //Write tikets to the database
  static Future<String> storeTiket({
    required double totalAmount,
    required String tripId,
    required List<PassengersModel> passengerDetailsList,
    required String operatorId,
    required String busId,
    required String uid,
  }) async {
    List<String> ticketIds = [];
    final pnr =
        '$uid-${DateTime.now().millisecondsSinceEpoch}'; //Create one pnr for one booking
    final displayPnr = DateTime.now().millisecondsSinceEpoch;
    try {
      for (var i = 0; i < passengerDetailsList.length; i++) {
        final ticketReference = FirebaseFirestore.instance
            .collection('tickets')
            .doc();
        final ticketId = ticketReference.id;
        final displayTicketId = 'TKT-$displayPnr-${i.toString()}';

        await ticketReference.set({
          'totalAmount': totalAmount,
          'ticketId': ticketId,
          'displayTicketId': displayTicketId,
          'tripId': tripId,
          'busId': busId,
          'passengerId': passengerDetailsList[i].fullName,
          'bookingId': pnr, //Stores a group of tickets
          'displayPnr': displayPnr,
          'operatorId': operatorId,
          'userId': uid,
          'seatNumber': passengerDetailsList[i].seatNumber,
          'borded': false,
          'ticketStatus': 'active', // can be Refunded or cancelled
          'createdAt': DateTime.now(),
        });
        ticketIds.add(ticketId);
        print('tiket added to database');
      }

      final bookingReference = FirebaseFirestore.instance
          .collection('bookings')
          .doc();
      await bookingReference.set({
        'pnr': pnr,
        'userId': uid,
        'ticketIds': ticketIds,
        'tripId': tripId,
      });
      await FirebaseFirestore.instance
          .collection('selectedSeats')
          .doc(uid)
          .update({'isConfirmed': true});
    } catch (e) {
      print('Error uploading tiket to database $e');
    }
    return pnr;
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
