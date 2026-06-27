import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class QrCode extends StatefulWidget {
  final String displayTicketId;
  final String ticketId;
  const QrCode({
    super.key,
    required this.displayTicketId,
    required this.ticketId,
  });
  @override
  State<QrCode> createState() => _QrCodeState();
}

class _QrCodeState extends State<QrCode> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: 16),
        Container(
          padding: EdgeInsets.all(4),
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
              ),
            ],
          ),
          child: PrettyQrView.data(
            data: widget.ticketId,
            errorCorrectLevel: QrErrorCorrectLevel.H,
            decoration: const PrettyQrDecoration(
              image: PrettyQrDecorationImage(
                image: NetworkImage(
                  'https://raw.githubusercontent.com/JTMN04/tiketi-assets/main/logo.jpg',
                ),
              ),
              quietZone: PrettyQrQuietZone.standard,
            ),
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
                fontWeight: FontWeight.w400,
              ),
            ),
            children: [
              TextSpan(
                text:
                    '\n${widget.displayTicketId}', //This should be generated dynamically based on the booking details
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
        ),
        SizedBox(height: 8),
      ],
    );
  }
}
