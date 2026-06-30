import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/models/trip_details_model.dart';
import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tiketi_plan_book_track/models/booked_trip.dart';
import 'package:tiketi_plan_book_track/screens/navigation/profile/sub_screens/my_bookings/booking.dart';

class MyBookingsBuilder extends StatefulWidget {
  const MyBookingsBuilder({super.key});

  @override
  State<MyBookingsBuilder> createState() => _MyBookingsBuilderState();
}

class _MyBookingsBuilderState extends State<MyBookingsBuilder> {
  Future<List<BookedTrip>>? ticketHistoryFuture;
  StreamSubscription<User?>? _authSubscription;
  bool _isLoading = false;
  bool _isFirebaseReady = false;
  int numberOfPassengers = 0;

  Future<List<BookedTrip>> _fetchBookings(String uid) async {
    QuerySnapshot<Map<String, dynamic>> bookingsSnapshot =
        await FirebaseFirestore.instance
            .collection('bookings')
            .where('userId', isEqualTo: uid)
            .get();
    if (bookingsSnapshot.docs.isEmpty) {
      print('snapshot is empty');
      return [];
    }

    final Map<String, dynamic> bookingLookUp = {
      for (var doc in bookingsSnapshot.docs)
        doc.data()['tripId'].toString(): doc.data()['pnr'] ?? 'N/A',
    };

    final List<String> tripIdsOfBooking = bookingLookUp.keys.toList();

    List<Future<DocumentSnapshot<Map<String, dynamic>>>> fetchFutures =
        tripIdsOfBooking.map((tripId) {
          numberOfPassengers++;
          return FirebaseFirestore.instance
              .collection('trips')
              .doc(tripId)
              .get();
        }).toList();

    List<DocumentSnapshot<Map<String, dynamic>>> tripsBookedDocs =
        await Future.wait(fetchFutures);
    List<BookedTrip> tripsBooked = [];
    for (var doc in tripsBookedDocs) {
      if (doc.exists && doc.data() != null) {
        final TripDetailsModel data = TripDetailsModel.fromJson(doc);
        final currentPnr = bookingLookUp[doc.id];

        tripsBooked.add(BookedTrip(tripDetails: data, pnr: currentPnr));
        print('aded');
      }
    }

    print('$tripsBooked querry');
    return tripsBooked;
  }

  @override
  void initState() {
    super.initState();
    _authSubscription = FirebaseAuth.instance.authStateChanges().listen((
      User? user,
    ) {
      if (user != null && mounted) {
        setState(() {
          _isFirebaseReady = true;
          //Trigger the fetch query ONLY when we have a valid, active UID string

          ticketHistoryFuture = _fetchBookings(user.uid);
        });
      }
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isFirebaseReady || ticketHistoryFuture == null) {
      return _buildSkeletonView(
        isLoading: true,
        data: List.generate(5, (i) => BookedTrip.dummy()),
      );
    }

    return FutureBuilder<List<BookedTrip>>(
      future: ticketHistoryFuture,
      builder: (context, snapshot) {
        final bool _isWaiting =
            snapshot.connectionState == ConnectionState.waiting;
        print('${snapshot.data} snapshot');

        if (snapshot.connectionState == ConnectionState.done) {
          print('${snapshot.data} snapshot');
        }

        final List<BookedTrip> realData = snapshot.data ?? [];
        final List<BookedTrip> ticketHistory = _isLoading
            ? List.generate(5, (index) => BookedTrip.dummy())
            : realData;

        print('real $realData');

        if (snapshot.connectionState == ConnectionState.done &&
            realData.isEmpty) {
          print('by list');
          return Center(
            child: Text(
              'You have no bookings yet, search for a trip now and start your journey.',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          );
        }

        print("$realData history");
        return _buildSkeletonView(isLoading: _isWaiting, data: ticketHistory);
      },
    );
  }

  Skeletonizer _buildSkeletonView({
    required bool isLoading,
    required List<BookedTrip> data,
  }) {
    return Skeletonizer(
      enabled: _isLoading,
      child: ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        itemCount: data.length,
        itemBuilder: (context, index) {
          return TripDetailsCard(
            ticketHistory: data[index].tripDetails,
            bookingPnr: data[index].pnr,
            numberOfPassengers: numberOfPassengers,
          );
        },
      ),
    );
  }
}

class TripDetailsCard extends StatelessWidget {
  final TripDetailsModel ticketHistory;
  final String bookingPnr;
  final int numberOfPassengers;
  const TripDetailsCard({
    super.key,
    required this.ticketHistory,
    required this.bookingPnr,
    required this.numberOfPassengers,
  });

  String _formatDate(String dateOfTravel) {
    DateTime parsedDate = DateTime.parse(dateOfTravel);
    return DateFormat('MMM d, E').format(parsedDate);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(0, 0, 0, 14),
      padding: EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ListTile(
            title: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: Row(
                    children: [
                      Text(
                        ticketHistory.tripOrigin,
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E),
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward,
                        color: Color(0xFF747780),
                        size: 20,
                      ),
                      Text(
                        ticketHistory.tripDestination,
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E),
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Expanded(child: Container()),
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color(0xFFC5F0D5),
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Comfirmed',
                          style: GoogleFonts.plusJakartaSans(
                            textStyle: TextStyle(
                              color: Color(0xFF00DC47),
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            subtitle: Padding(
              padding: const EdgeInsets.fromLTRB(0, 4, 0, 0),
              child: Wrap(
                spacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    color: Color(0xFF1C3D6E),
                    size: 20,
                  ),
                  Text(
                    _formatDate(ticketHistory.dateOfTravel),
                    style: GoogleFonts.plusJakartaSans(
                      textStyle: TextStyle(
                        color: Color(0xFF1C3D6E),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Color(0xFFC5C4D1),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.person_outlined,
                    color: Color(0xFF1C3D6E),
                    size: 20,
                  ),
                  Text(
                    '$numberOfPassengers Passenger(s)',
                    style: GoogleFonts.plusJakartaSans(
                      textStyle: TextStyle(
                        color: Color(0xFF1C3D6E),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 8),
          FilledButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Booking(
                    bookingDetails: ticketHistory,
                    bookingPnr: bookingPnr,
                  ),
                ),
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: Color(0xFF2D2974),
              foregroundColor: Color(0xFFE7E8E9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: SizedBox(
              width: 150,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8,
                children: [
                  Icon(Icons.confirmation_num_outlined),
                  Text(
                    'View Booking',
                    style: GoogleFonts.plusJakartaSans(
                      textStyle: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
