import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:tiketi_plan_book_track/models/ticket_model.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tiketi_plan_book_track/models/trip_details_model.dart';

class MyBookingsBuilder extends StatefulWidget {
  final dynamic ticketSnapshot;
  const MyBookingsBuilder({super.key, required this.ticketSnapshot});

  @override
  State<MyBookingsBuilder> createState() => _MyBookingsBuilderState();
}

class _MyBookingsBuilderState extends State<MyBookingsBuilder> {
  bool _isLoading = false;

  Future<List<TripDetailsModel>> _fetchBookings() async {
    User? user = FirebaseAuth.instance.currentUser;
    QuerySnapshot<Map<String, dynamic>> bookingsSnapshot =
        await FirebaseFirestore.instance
            .collection('bookings')
            .where('userId', isEqualTo: user!.uid)
            .get();
    if (bookingsSnapshot.docs.isEmpty) {
      return [];
    }
    final List<String> tripIdsOfBooking = bookingsSnapshot.docs.map((docs) {
      return docs['tripId'].toString();
    }).toList();

    List<Future<DocumentSnapshot<Map<String, dynamic>>>> fetchFutures =
        tripIdsOfBooking.map((tripId) {
          return FirebaseFirestore.instance
              .collection('trips')
              .doc(tripId)
              .get();
        }).toList();

    List<DocumentSnapshot<Map<String, dynamic>>> tripsBookedDocs =
        await Future.wait(fetchFutures);
    List<TripDetailsModel> tripsBooked = [];
    for (var doc in tripsBookedDocs) {
      if (doc.exists && doc.data() != null) {
        TripDetailsModel data = TripDetailsModel.fromJson(doc);
        tripsBooked.add(data);
      }
    }
    return tripsBooked;
  }

  late Future<List<TripDetailsModel>> tripsBooked;

  @override
  void initState() {
    super.initState();
    tripsBooked = _fetchBookings();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<TripDetailsModel>>(
      future: tripsBooked,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          _isLoading = true;
        }
        if (!_isLoading && (!snapshot.hasData || snapshot.data!.isEmpty)) {
          return SizedBox.shrink();
        }
        if (snapshot.hasData ||
            snapshot.connectionState == ConnectionState.done) {
          _isLoading = false;
        }

        final List<TripDetailsModel> ticketHistory = !_isLoading
            ? snapshot.data!.map((operatorJson) {
                return TicketModel.fromJson(operatorJson);
              }).toList()
            : List.generate(5, (index) => TripDetailsModel.dummy());
        return Skeletonizer(
          enabled: _isLoading,
          child: ListView.builder(
            itemCount: ticketHistory.length,
            itemBuilder: (context, index) {
              return TripDetailsCard();
            },
          ),
        );
      },
    );
  }
}

class TripDetailsCard extends StatelessWidget {
  const TripDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.rectangle),
      child: ListTile(
        title: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          children: [
            Text(
              widget.from,
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(Icons.arrow_forward, color: Color(0xFF747780), size: 20),
            Text(
              widget.to,
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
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
                dateOfTravel,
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
              Icon(Icons.person_outlined, color: Color(0xFF1C3D6E), size: 20),
              Text(
                '1 Passenger(s)',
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
        trailing: InkWell(
          onTap: () {},
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xFFEDEEEF),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.edit_outlined,
              color: Color(0xFF1C3D6E),
              size: 18,
            ),
          ),
        ),
      ),
    );
  }
}
