import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:tiketi_plan_book_track/components/bottom_nav_bar.dart';
import 'package:tiketi_plan_book_track/components/ticket_qr_code.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tiketi_plan_book_track/models/booking_bundle.dart';
import 'package:tiketi_plan_book_track/models/ticket_model.dart';
import 'package:tiketi_plan_book_track/models/trip_details_model.dart';
import 'package:tiketi_plan_book_track/models/operator_model.dart';

class Booking extends StatefulWidget {
  final TripDetailsModel
  bookingDetails; // This should be a model class representing the booking details
  final String bookingPnr;

  const Booking({
    super.key,
    required this.bookingDetails,
    required this.bookingPnr,
  });

  @override
  State<Booking> createState() => _BookingState();
}

class _BookingState extends State<Booking> {
  bool _isLoading = false;

  Future<BookingBundle> _getTicketInfo() async {
    QuerySnapshot<Map<String, dynamic>> snapshot = await FirebaseFirestore
        .instance
        .collection('tickets')
        .where('bookingId', isEqualTo: widget.bookingPnr)
        .get();

    if (snapshot.docs.isEmpty) {
      print('snapshot is Empty');
      return BookingBundle(ticketList: []);
    }

    final List<TicketModel> ticketsList = snapshot.docs.map((ticket) {
      return TicketModel.fromJson(ticket);
    }).toList();

    final String operatorId = ticketsList[0].operatorId;

    DocumentSnapshot<Map<String, dynamic>> operatorDoc = await FirebaseFirestore
        .instance
        .collection('busOperators')
        .doc(operatorId)
        .get();
    OperatorModel? operatorDetails;
    if (operatorDoc.exists && operatorDoc.data() != null) {
      operatorDetails = OperatorModel.fromJson(operatorDoc);
      print('operator name is ${operatorDetails.operatorName}');
    }

    return BookingBundle(
      ticketList: ticketsList,
      operatorDetails: operatorDetails,
    );
  }

  late Future<BookingBundle> _bookingFuture;

  @override
  void initState() {
    super.initState();
    _bookingFuture = _getTicketInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8f9fa),
      appBar: AppBar(
        title: Text(
          'My Bookings',
          style: GoogleFonts.plusJakartaSans(
            textStyle: TextStyle(
              color: Color(0xFF1C3D6E),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            if (mounted) {
              Navigator.pop(context);
            }
          },
          icon: Icon(Icons.arrow_back, color: Color(0xFF1C3D6E)),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(16, 16, 16, 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                alignment: AlignmentDirectional.center,
                children: <Widget>[
                  Container(
                    width: 85,
                    height: 85,
                    decoration: BoxDecoration(
                      color: Color(0xFFC5F0D5),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 55,
                    height: 55,
                    decoration: BoxDecoration(
                      color: Color(0xFF00DC47),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.check, color: Colors.white, size: 26),
                  ),
                ],
              ),
              SizedBox(height: 16),
              FutureBuilder(
                future: _bookingFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    _isLoading = true;
                    return Center(
                      child: Container(
                        margin: EdgeInsets.fromLTRB(0, 0, 0, 8),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  final bundle = snapshot.data;

                  if (bundle == null || bundle.ticketList.isEmpty) {
                    return Center(child: Text('There are no tickets found'));
                  }

                  final List<TicketModel> tickets = bundle.ticketList;
                  final OperatorModel operatorDetails =
                      bundle.operatorDetails ?? OperatorModel.dummy();
                  DateTime parsedDate = DateTime.parse(
                    widget.bookingDetails.dateOfTravel,
                  );
                  String dateOfTravel = DateFormat(
                    'MMM d, E',
                  ).format(parsedDate);

                  return Column(
                    children: [
                      ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        scrollDirection: Axis.vertical,
                        itemCount: tickets.length,
                        itemBuilder: (context, index) {
                          if (tickets.length == 1) {
                            return QrCode(
                              displayTicketId: tickets[index].displayTicketId,
                              ticketId: tickets[index].ticketId,
                            );
                          } else {
                            return Container(
                              margin: EdgeInsets.fromLTRB(0, 0, 0, 8),
                              child: ListTileTheme(
                                tileColor: Colors.white,
                                child: ExpansionTile(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      12,
                                    ), // Radius when expanded
                                  ),
                                  collapsedShape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      12,
                                    ), // Radius when closed
                                  ),
                                  collapsedBackgroundColor: Colors.white,
                                  title: Text(
                                    tickets[index].fullName,
                                    style: GoogleFonts.plusJakartaSans(
                                      textStyle: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                  subtitle: Text(
                                    'Seat: ${tickets[index].seatNumber.toString()}',
                                    style: GoogleFonts.plusJakartaSans(
                                      textStyle: TextStyle(fontSize: 14),
                                    ),
                                  ),
                                  children: <Widget>[
                                    QrCode(
                                      displayTicketId:
                                          tickets[index].displayTicketId,
                                      ticketId: tickets[index].ticketId,
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                        },
                      ),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Trip Details',
                                style: GoogleFonts.plusJakartaSans(
                                  textStyle: TextStyle(
                                    color: Color(0xFF1C3D6E),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              SizedBox(height: 8),
                              Row(
                                children: [
                                  Wrap(
                                    direction: Axis.vertical,
                                    spacing: 4,
                                    children: [
                                      Text(
                                        'From',
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        widget.bookingDetails.tripOrigin,
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '${widget.bookingDetails.tripStartTime}, $dateOfTravel',
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  Wrap(
                                    alignment: WrapAlignment.center,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    direction: Axis.vertical,
                                    spacing: 4,
                                    children: [
                                      Icon(
                                        Icons.directions_bus,
                                        color: Color(0xFF1C3D6E),
                                      ),
                                      Text(
                                        '|',
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  Wrap(
                                    alignment: WrapAlignment.end,
                                    crossAxisAlignment: WrapCrossAlignment.end,
                                    direction: Axis.vertical,
                                    spacing: 4,
                                    children: [
                                      Text(
                                        'To',
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        widget.bookingDetails.tripDestination,
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '04:00 PM, $dateOfTravel', // This should ideally be the actual arrival time, but for demonstration, it's hardcoded
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Divider(
                                height: 1,
                                color: Color(
                                  0xFF1C3D6E,
                                ).withValues(alpha: 0.12),
                              ),
                              SizedBox(height: 16),
                              Row(
                                children: [
                                  Wrap(
                                    alignment: WrapAlignment.start,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.start,
                                    direction: Axis.vertical,
                                    spacing: 4,
                                    children: [
                                      Text(
                                        'Passenger(s)',
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      ...tickets.map((ticket) {
                                        return Text(
                                          ticket.fullName,
                                          style: GoogleFonts.plusJakartaSans(
                                            textStyle: TextStyle(
                                              color: Color(0xFF1C3D6E),
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                  Spacer(),
                                  Wrap(
                                    alignment: WrapAlignment.end,
                                    crossAxisAlignment: WrapCrossAlignment.end,
                                    direction: Axis.vertical,
                                    spacing: 4,
                                    children: [
                                      Text(
                                        'Seat Number(s)',
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      ...tickets.map((ticket) {
                                        return Text(
                                          '${ticket.seatNumber}',
                                          style: GoogleFonts.plusJakartaSans(
                                            textStyle: TextStyle(
                                              color: Color(0xFF1C3D6E),
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        );
                                      }),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 16),
                              Row(
                                children: [
                                  Wrap(
                                    alignment: WrapAlignment.start,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.start,
                                    direction: Axis.vertical,
                                    spacing: 4,
                                    children: [
                                      Text(
                                        'Bus Operator',
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        operatorDetails.operatorName,
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  Wrap(
                                    alignment: WrapAlignment.end,
                                    crossAxisAlignment: WrapCrossAlignment.end,
                                    direction: Axis.vertical,
                                    spacing: 4,
                                    children: [
                                      Text(
                                        'Bus Type',
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        operatorDetails.busLayout.busName,
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            'Total Amount Paid',
                            style: GoogleFonts.plusJakartaSans(
                              textStyle: TextStyle(
                                color: Color(0xFF1C3D6E),
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          subtitle: Text(
                            'K${tickets[0].totalAmount.toStringAsFixed(2)}',
                            style: GoogleFonts.plusJakartaSans(
                              textStyle: TextStyle(
                                color: Color(0xFF1C3D6E),
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          trailing: TextButton(
                            onPressed: () {},
                            child: Text(
                              'View Breakdown',
                              style: GoogleFonts.plusJakartaSans(
                                textStyle: TextStyle(
                                  color: Color(0xFF5B1EFF),
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 24),
                      FilledButton(
                        onPressed: () {},
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(55, 60),
                          backgroundColor: Color(0xFF2D2974),
                          foregroundColor: Color(0xFFE7E8E9),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          spacing: 4,
                          children: [
                            Icon(Icons.share, size: 16, color: Colors.white),
                            Text(
                              'Share Ticket',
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
                      SizedBox(height: 8),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Book Again',
                          style: GoogleFonts.plusJakartaSans(
                            textStyle: TextStyle(
                              color: Color(0xFF1C3D6E),
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
