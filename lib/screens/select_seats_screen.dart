import 'package:flutter/material.dart';
import 'package:tiketi_plan_book_track/models/trip_details_model.dart';
import 'package:tiketi_plan_book_track/models/user_model.dart';
import 'package:google_fonts/google_fonts.dart';

class SelectSeatsScreen extends StatefulWidget {
  final dynamic tripData;
  final int numberOfPassengers;

  const SelectSeatsScreen({super.key, required this.tripData, required this.numberOfPassengers});
  
  @override
  State<SelectSeatsScreen> createState() => _SelectSeatsScreenState();
}

class _SelectSeatsScreenState extends State<SelectSeatsScreen> {
  final _user = UserModel(
    fullName: 'Justin Towa', 
    uid: '', 
    email: 'tiketiUser@gmail.com', 
    profileUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCo3jfz6NR9IY0vr55lWcv3Ap3CuXin5gRp9A-a7nXmMRPv-QzAh8AQHhEXL5n_bc4PLindkykwTGGFgMepjLdHrBqjz8IbAh8RGTN0CeYaNe9TrYX87JoF5tAC15XSF2zkKloE7VpyBcX0fwDBoBOFN_VM6yB8Wkbo0d6_snnUuZn_MN8jH5YEPEp5thR32b9hvCSYoCYy3AAXx8PyYhgE4x2QsbOuUSFibDatJ-fgQsyfp3SUkiH_od8RWgjmI71lPvNSsONAR-OM'
  );
  
  late final bus = widget.tripData.busLayout;
  late final int totalGridCells = (bus.rows * bus.columns).toInt();
  //Mockup data from the database
  final List<int> _selectedSeats = [];
  final List<int> _alreadyBookedSeats =[3, 4, 12, 18, 19, 25];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8f9fa),
      appBar: AppBar(
        title: Text(
          'Select Seats',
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
        actions: <Widget>[
          TextButton(
            onPressed: () {
              // Handle profile button press
              setState(() {
                _selectedSeats.clear();
              });
            },
            child: Text(
              'Clear',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 16,
                  fontWeight: FontWeight.w500
                )
              ),
            )
          ),
          const SizedBox(width: 16,),
        ],
        elevation: 0,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,   
        surfaceTintColor: Colors.transparent,
      ),
      body: Column(
        children: [
          // Seat selection UI goes here
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: AvailabilityCard(),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.fromLTRB(25, 16, 25, 40),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Color(0xFFCBD5E1)
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 24,
                    offset: Offset(0, 8)
                  )
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: Color(0xFFE7E8E9),
                          borderRadius: BorderRadius.circular(24)
                        ),
                        child: Icon(
                          Icons.directions_car_outlined,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      Text(
                        'Front',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 13
                          )
                        ),
                      )
                    ],  
                  ),
                  SizedBox(height: 16,),
                  Divider(height: 1,),
                  SizedBox(height: 32,),
                  Expanded(
                    child: Flexible(
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const ScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: bus.columns,
                            crossAxisSpacing: 1,
                            mainAxisSpacing: 10,
                            childAspectRatio: 1
                          ),
                          itemCount: totalGridCells,
                          itemBuilder: (context, index) {
                            final int columns = bus.columns.toInt();
                            final int currentRow = index ~/ columns;
                            final int currentColumn = index % columns;
                            final aisleIndices = bus.aisleIndices.cast<int>();
                            // AISLE CHECK: If current column matches walking aisle layout parameters, render blank space
                            if (aisleIndices.contains(currentColumn)) {
                                  return const SizedBox.shrink(); // Empty space representing the bus aisle corridor
                            }
                            // Calculate actual physical chair identifier integer sequence numbering
                            final int seatNumber =
                              (currentRow * (columns - aisleIndices.length) +
                              (currentColumn -
                                  aisleIndices.where((int i) => i < currentColumn).length) +
                              1).toInt();
                                            // Safety break check to protect bounds against extra trailing empty cell counts
                            if (seatNumber > bus.totalSeats) return const SizedBox.shrink();
                        
                            final bool isBooked = _alreadyBookedSeats.contains(seatNumber);
                            final bool isSelected = _selectedSeats.contains(seatNumber);
                        
                            return GestureDetector(
                              onTap: isBooked? null : () {
                                setState(() {
                                  if(isSelected) {
                                    _selectedSeats.remove(seatNumber);
                                  } else {
                                    _selectedSeats.add(seatNumber);
                                  }                        
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: isBooked? const Color(0xFFE2E8F0) 
                                            : isSelected? const Color(0xFF1C3D6E) : const Color(0xFFE7E8E9),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: isBooked? Colors.transparent: 
                                              isSelected? Color(0xFF1C3D6E): Color(0xFFCBD5E1),
                                      width: 1                                
                                    )
                                  ),
                                  child: isBooked? Icon(
                                          Icons.close,
                                          size: 16,
                                          color: Colors.grey,
                                        ) : 
                                          Center(
                                            child: Text(
                                              '$seatNumber',
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.plusJakartaSans(
                                                textStyle: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                  color: isSelected? Colors.white: Color(0xFF1C3D6E)
                                                )
                                              ),
                                            ),
                                          ) 
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 32,),
                  Divider(height: 1,),
                  SizedBox(height: 16,),
                  Text(
                    'Rear',
                    style: GoogleFonts.plusJakartaSans(
                      textStyle: TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 13
                      )
                    ),
                  )
                ],
              ),
            ),
          ),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 16,
                  offset: Offset(0, 8)
                )
              ]
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                        'Selected seats',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 13
                          )
                        ),
                      ),
                        
                  Row(
                    children:_selectedSeats.map((selected) {
                        return Text(
                          '$selected',
                          style: GoogleFonts.plusJakartaSans(
                            textStyle: TextStyle(
                              color: Color(0xFF6B7280),
                              fontSize: 13
                            )
                          ),
                        );
                      }).toList()
                  ),
                  ],
                ),
              ],
            )
          )
        ],
      )
    );
  }
}

class AvailabilityCard extends StatelessWidget {
  const AvailabilityCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        //Available sesats look like this
        Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: Color(0xFFE7E8E9),
                shape: BoxShape.rectangle,
                border: Border.all(color: Color(0xFFCBD5E1), width: 1),
                borderRadius: BorderRadius.all(
                  Radius.circular(4),
                ),
              ),
            ),
            SizedBox(width: 8,),
            Text(
              'Available',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 14,
                  fontWeight: FontWeight.bold
                )
              ),
            ),
          ]
        ),
        SizedBox(width: 25,),
        Row(
          children: [
            //Teken seats look like this
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Color(0xFFE7E8E9),
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.all(
                  Radius.circular(4),
                ),
              ),
              child: Icon(
                Icons.close,
                size: 16,
                color: Colors.grey,
              ),
            ),
            SizedBox(width: 8,),
            Text(
              'Taken',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 14,
                  fontWeight: FontWeight.bold
                )
              ),
            ),
          ]
        ),
        SizedBox(width: 25,),
        //Selected seats look like this
        Row(
          children: [
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Color(0xFF1C3D6E),
                borderRadius: BorderRadius.all(
                  Radius.circular(4),
                ),
              ),
              child: Icon(
                Icons.check,
                size: 16,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 8,),
            Text(
              'Selected',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 14,
                  fontWeight: FontWeight.bold
                )
              ),
            ),
          ]
        )
      ],
    );
  }
}