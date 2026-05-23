import 'package:flutter/material.dart';
import 'package:tiketi_plan_book_track/models/user_model.dart';
import 'package:google_fonts/google_fonts.dart';

class PassengerDetailsScreen extends StatefulWidget {
  final dynamic tripData;
  final List<int> selectedSeats;
  
  const PassengerDetailsScreen({super.key, required this.tripData, required this.selectedSeats});

  @override
  State<PassengerDetailsScreen> createState() => _PassengerDetailsScreenState();
}

class _PassengerDetailsScreenState extends State<PassengerDetailsScreen> {
  final _user = UserModel(
    fullName: 'Justin Towa', 
    uid: '', 
    email: 'tiketiUser@gmail.com', 
    profileUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCo3jfz6NR9IY0vr55lWcv3Ap3CuXin5gRp9A-a7nXmMRPv-QzAh8AQHhEXL5n_bc4PLindkykwTGGFgMepjLdHrBqjz8IbAh8RGTN0CeYaNe9TrYX87JoF5tAC15XSF2zkKloE7VpyBcX0fwDBoBOFN_VM6yB8Wkbo0d6_snnUuZn_MN8jH5YEPEp5thR32b9hvCSYoCYy3AAXx8PyYhgE4x2QsbOuUSFibDatJ-fgQsyfp3SUkiH_od8RWgjmI71lPvNSsONAR-OM'
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8f9fa),
      appBar: AppBar(
        title: Text(
          'Tiketi',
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
        actions: <Widget> [
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(_user.profileUrl),
          ),
        const SizedBox(width: 16),
        ],
        elevation: 0,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,   
        surfaceTintColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          children: [
            TripDetailsCard(widget: widget)
          ],
        ),
      )
    );
  }
}

class TripDetailsCard extends StatelessWidget {
  const TripDetailsCard({
    super.key,
    required this.widget,
  });

  final PassengerDetailsScreen widget;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 13, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        shape: BoxShape.rectangle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: Offset(0, 8)
          )
        ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              'Departure',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 13,
                  fontWeight: FontWeight.w500
                )
              ),
            ),
            subtitle: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              children: [
                Text(
                  '${widget.tripData.tripOrigin} to ${widget.tripData.tripDestination}',
                  style: GoogleFonts.plusJakartaSans(
                    textStyle: TextStyle(
                      color: Color(0xFF1C3D6E),
                      fontSize: 18,
                      fontWeight: FontWeight.w600
                    )
                  ),
                )
              ],
            ),
            trailing: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Color(0xFFEDEEEF),
                borderRadius: BorderRadius.circular(6),
                shape: BoxShape.rectangle
              ),
              child: Text(
                '${widget.selectedSeats.length} seat(s)',
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 13,
                    fontWeight: FontWeight.w500
                  )
                ),
              )
            ),
          ),
          SizedBox(height: 13,),
          Divider(height: 0.12,),
          SizedBox(height: 13,),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 4, 0, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 6,
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  color: Color(0xFF1C3D6E),
                  size: 20,
                ),
                Text(
                  '${widget.tripData.dateOfTravel}, ${widget.tripData.tripStartTime}',
                  style: GoogleFonts.plusJakartaSans(
                    textStyle: TextStyle(
                      color:Color(0xFF1C3D6E),
                      fontSize: 14,
                      fontWeight: FontWeight.w500 
                    )
                  ),
                ),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Color(0xFFC5C4D1),
                        shape: BoxShape.circle
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      style: GoogleFonts.plusJakartaSans(
                        textStyle: const TextStyle(
                          color: Color(0xFF1C3D6E),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      children: [
                        // Inline Seat Icon
                        const WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: Padding(
                            padding: EdgeInsets.only(right: 4.0),
                            child: Icon(
                              Icons.airline_seat_recline_normal_outlined,
                              color: Color(0xFF1C3D6E),
                              size: 20,
                            ),
                          ),
                        ),
                        // The "Seats: " Label
                        const TextSpan(text: 'Seats: '),
                        
                        // Dynamic Seat List that wraps perfectly line-by-line
                        ...widget.selectedSeats.asMap().entries.map((entry) {
                          int index = entry.key;
                          var selected = entry.value;
                          bool isLast = index == widget.selectedSeats.length - 1;
                          
                          return TextSpan(
                            text: isLast ? '$selected' : '$selected, ',
                          );
                        }),
                      ],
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