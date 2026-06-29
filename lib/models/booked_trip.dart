import 'package:tiketi_plan_book_track/models/trip_details_model.dart';

class BookedTrip {
  TripDetailsModel tripDetails;
  String pnr;

  BookedTrip({required this.tripDetails, required this.pnr});

  factory BookedTrip.dummy() {
    return BookedTrip(
      tripDetails: TripDetailsModel.dummy(),
      pnr: 'xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx',
    );
  }
}
