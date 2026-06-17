import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/models/passengers_model.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/booking/booking_comfirmation_screen.dart';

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
  dynamic bookingDetails;
  bool hasCompiledBookingDetails = false;

  dynamic _compileBookingDetails() {
    // Compile booking details into a structured format
    bookingDetails = {
      'tripOrigin': widget.tripData.tripOrigin,
      'tripDestination': widget.tripData.tripDestination,
      'dateOfTravel': widget.tripData.dateOfTravel,
      'tripStartTime': widget.tripData.tripStartTime,
      'passengers': widget.passengerDetails,
      'totalAmount': widget.totalSeatPrice + convenienceFee,
      'busOperator': widget.tripData.operatorName,
      'busType': widget.tripData.busLayout.busName,
    };
    return bookingDetails;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
      body: Column(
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
                        Center(child: Text('Card Payment Method Coming Soon!')),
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
                  onPressed: () {
                    if (!hasCompiledBookingDetails) {
                      bookingDetails = _compileBookingDetails();
                      print(
                        bookingDetails,
                      ); // For demonstration, printing the compiled booking details
                      hasCompiledBookingDetails =
                          true; // Ensure details are compiled only once
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BookingComfirmation(
                          bookingDetails:
                              bookingDetails, // Pass the compiled booking details to the confirmation screen
                        ),
                      ),
                    );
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
                    'Pay K${(widget.totalSeatPrice + convenienceFee).toStringAsFixed(2)}',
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
