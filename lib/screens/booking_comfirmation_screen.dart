import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BookingComfirmation extends StatefulWidget {
  const BookingComfirmation({super.key});
  @override
  State<BookingComfirmation> createState() => _BookingComfirmationState();
}

class _BookingComfirmationState extends State<BookingComfirmation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8f9fa),
      appBar: AppBar(
        title: Text(
          'Booking Confirmation',
          style: GoogleFonts.plusJakartaSans(
            textStyle: TextStyle(
              color: Color(0xFF1C3D6E),
              fontSize: 24,
              fontWeight: FontWeight.bold
            )
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back,
            color: Color(0xFF1C3D6E),
          )
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,   
        surfaceTintColor: Colors.transparent,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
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
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 26,
                  ),
                )
              ]
            ),
            SizedBox(height: 16),
            Text(
              'Booking Comfirmed!',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 24,
                  fontWeight: FontWeight.bold
                )
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Your journey is secured. Have a safe and comfortable trip. You can check your booking details in the "My Bookings" section.',
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 14,
                )
              ),
            ),
            SizedBox(height: 24),
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  )
                ]
              ),
            ),
            SizedBox(height: 8),
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                text: 'Ticket ID',
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 14,
                    fontWeight: FontWeight.w400
                  )
                ),
                children: [
                  TextSpan(
                    text: '\nTKT-XGZ987654', //This should be generated dynamically based on the booking details
                    style: GoogleFonts.plusJakartaSans(
                      textStyle: TextStyle(
                        color: Color(0xFF1C3D6E),
                        fontSize: 16,
                        fontWeight: FontWeight.w600
                      )
                    ),
                  )
                ]
              )
            )
          ],
        ),
      ),
    );
  }
}