import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/components/bottom_nav_bar.dart';
import 'package:tiketi_plan_book_track/models/passengers_model.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/booking/booking_comfirmation_screen.dart';
import 'package:tiketi_plan_book_track/services/firestore_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/home_screen.dart';

class PaymentScreen extends StatefulWidget {
  final double totalSeatPrice;
  final dynamic tripData;
  final List<PassengersModel> passengerDetails;

  const PaymentScreen({
    super.key,
    required this.totalSeatPrice,
    required this.tripData,
    required this.passengerDetails,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final double convenienceFee =
      5.00; // Assuming a fixed convenience fee for demonstration
  late Map<String, dynamic> bookingDetails;
  bool hasCompiledBookingDetails = false;
  bool _isLoading = false;
  bool _isGenerated = false;
  late final Future<String> bookingPnr;

  Map<String, dynamic> _compileBookingDetails() {
    // Compile booking details into a structured format
    bookingDetails = {
      'tripId': widget.tripData.tripId,
      'tripOrigin': widget.tripData.tripOrigin,
      'tripDestination': widget.tripData.tripDestination,
      'dateOfTravel': widget.tripData.dateOfTravel,
      'tripStartTime': widget.tripData.tripStartTime,
      'passengers': widget.passengerDetails,
      'totalAmount': widget.totalSeatPrice + convenienceFee,
      'busOperator': widget.tripData.operatorName,
      'busType': widget.tripData.busLayout.busName,
      'busId': widget.tripData.busLayout.busId,
    };
    return bookingDetails;
  }

  Future<bool> _generateTicket(String uid) async {
    bookingPnr = FirestoreService.storeTiket(
      tripId: widget.tripData.tripId,
      operatorId: widget.tripData.id,
      busId: widget.tripData.busLayout.busId,
      passengerDetailsList: widget.passengerDetails,
      uid: uid,
      totalAmount: widget.totalSeatPrice + convenienceFee,
    );
    final bookingPnrString = await bookingPnr;
    if (bookingPnrString.isNotEmpty) {
      setState(() {
        _isGenerated = true;
        _isLoading = false;
      });
      return _isGenerated;
    }
    return _isGenerated;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    void navigateToNextScreen() {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => BookingComfirmation(
            bookingDetails:
                bookingDetails, // Pass the compiled booking details to the confirmation screen
            bookingPnr: bookingPnr,
          ),
        ),
        (Route<dynamic> route) => false,
      );
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        context.go('/navbar');
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFf8f9fa),
        appBar: AppBar(
          title: Text(
            'Checkout',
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
              widget.passengerDetails.clear();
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
        body: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    margin: EdgeInsets.fromLTRB(0, 16, 0, 0),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(Icons.lock_outlined, color: Color(0xFF007741)),
                        SizedBox(width: 4),
                        Text(
                          'Secure Payment',
                          style: GoogleFonts.plusJakartaSans(
                            textStyle: TextStyle(
                              color: Color(0xFF007741),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TripSummaryCard(
                    widget: widget,
                    convenienceFee: convenienceFee,
                  ),
                ),
                SizedBox(height: 24),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Pament Method',
                    style: GoogleFonts.plusJakartaSans(
                      textStyle: TextStyle(
                        color: Color(0xFF1C3D6E),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Expanded(
                  child: DefaultTabController(
                    length: 2,
                    child: Column(
                      children: [
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 16),
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TabBar(
                            dividerColor: Colors.transparent,
                            labelColor: Color(0xFF1C3D6E),
                            unselectedLabelColor: Color(0xFF747780),
                            indicatorColor: Color(0xFF1C3D6E),
                            tabs: [
                              Tab(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.phone_android_outlined),
                                    SizedBox(width: 4),
                                    Text('Mobile Money'),
                                  ],
                                ),
                              ),
                              Tab(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.credit_card_outlined),
                                    SizedBox(width: 4),
                                    Text('Card Payment'),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: TabBarView(
                            children: [
                              Center(
                                child: Text(
                                  'Mobile Money Payment Method Coming Soon!',
                                ),
                              ),
                              Center(
                                child: Text('Card Payment Method Coming Soon!'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.12),
                        blurRadius: 16,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FilledButton(
                        onPressed: () async {
                          bool ticketUploaded;
                          setState(() {
                            _isLoading = true;
                          });
                          if (!hasCompiledBookingDetails) {
                            bookingDetails = _compileBookingDetails();
                            User? user = FirebaseAuth.instance.currentUser;
                            if (user != null) {
                              ticketUploaded = await _generateTicket(user.uid);

                              if (ticketUploaded) {
                                navigateToNextScreen();
                              }
                            }
                            print(
                              bookingDetails,
                            ); // For demonstration, printing the compiled booking details
                            hasCompiledBookingDetails =
                                true; // Ensure details are compiled only once
                          }
                        },
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(55, 60),
                          backgroundColor: Color(0xFF2D2974),
                          foregroundColor: Color(0xFFE7E8E9),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: Text(
                          'Pay K${(widget.totalSeatPrice + convenienceFee).toStringAsFixed(2)}', //The amount that is in the database should be divided by the number of passengers, and the total amount of the booking should be in the bookings in the database.
                          style: GoogleFonts.plusJakartaSans(
                            textStyle: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            if (_isLoading)
              Container(
                color: colorScheme.primaryContainer.withValues(alpha: 0.7),
                child: Center(
                  child: CircularProgressIndicator(color: colorScheme.primary),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class TripSummaryCard extends StatelessWidget {
  const TripSummaryCard({
    super.key,
    required this.widget,
    required this.convenienceFee,
  });

  final PaymentScreen widget;
  final double convenienceFee;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 4,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Trip Summary',
            style: GoogleFonts.plusJakartaSans(
              textStyle: TextStyle(
                color: Color(0xFF1C3D6E),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Wrap(
                spacing: 8,
                children: [
                  Text(
                    '${widget.tripData.tripOrigin}',
                    style: GoogleFonts.plusJakartaSans(
                      textStyle: TextStyle(
                        color: Color(0xFF1C3D6E),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Icon(Icons.arrow_forward, color: Color(0xFF747780)),
                  Text(
                    '${widget.tripData.tripDestination}',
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
              Text(
                '${widget.passengerDetails.length} Passenger(s)',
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
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '${widget.tripData.dateOfTravel}, ${widget.tripData.tripStartTime}',
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Spacer(),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: GoogleFonts.plusJakartaSans(
                      textStyle: TextStyle(
                        color: Color(0xFF1C3D6E),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    children: [
                      const TextSpan(text: 'Seat(s): '),
                      ...widget.passengerDetails.asMap().entries.map((entry) {
                        int index = entry.key;
                        PassengersModel passengers = entry.value;
                        bool isLast =
                            index == widget.passengerDetails.length - 1;

                        return TextSpan(
                          text: !isLast
                              ? '${passengers.seatNumber}, '
                              : '${passengers.seatNumber}',
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Divider(color: Color(0xFFC5C4D1)),
          SizedBox(height: 8),
          Row(
            children: [
              Text(
                'Ticket fare x${widget.passengerDetails.length}',
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Spacer(),
              Text(
                'K${widget.totalSeatPrice.toStringAsFixed(2)}',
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
          Row(
            children: [
              Text(
                'Convinience fee',
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Spacer(),
              Text(
                'K${convenienceFee.toStringAsFixed(2)}', //Assuming a fixed convenience fee for demonstration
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
          SizedBox(height: 8),
          Divider(color: Color(0xFFC5C4D1)),
          SizedBox(height: 8),
          Row(
            children: [
              Text(
                'Total Amount',
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Spacer(),
              Text(
                'K${(widget.totalSeatPrice + convenienceFee).toStringAsFixed(2)}',
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
