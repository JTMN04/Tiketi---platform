import 'package:cloud_firestore/cloud_firestore.dart';

class TicketModel {
  final String ticketId;
  final String displayTicketId;
  final String busId;
  final String fullName;
  final String displayPnr;
  final String uid;
  final int seatNumber;
  final bool borded;
  final String ticketStatus; // can be Refunded or cancelled

  TicketModel({
    required this.ticketId,
    required this.displayTicketId,
    required this.busId,
    required this.fullName,
    required this.displayPnr,
    required this.uid,
    required this.seatNumber,
    required this.borded,
    required this.ticketStatus,
  });

  //From database json
  factory TicketModel.fromJson(DocumentSnapshot docs) {
    return TicketModel(
      ticketId: docs['ticketId'],
      displayTicketId: docs['displayTicketId'],
      busId: docs['busId'],
      fullName: docs['passengerId'],
      displayPnr: docs['displayPnr'].toString(),
      uid: docs['userId'],
      seatNumber: docs['seatNumber'],
      borded: docs['borded'],
      ticketStatus: docs['ticketStatus'],
    );
  }

  factory TicketModel.dummy() {
    return TicketModel(
      ticketId: 'abcsfdfjfks',
      displayTicketId: 'TKT-12455322-1',
      busId: 'ABC 123',
      fullName: 'John Doe',
      displayPnr: '123243',
      uid: 'wertu345678ertyu',
      seatNumber: 3,
      borded: false,
      ticketStatus: 'active',
    );
  }
}
