import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/booking/passenger_details_screen.dart';

class SelectSeatsScreen extends StatefulWidget {
  final dynamic tripData;
  final int numberOfPassengers;

  const SelectSeatsScreen({
    super.key,
    required this.tripData,
    required this.numberOfPassengers,
  });

  @override
  State<SelectSeatsScreen> createState() => _SelectSeatsScreenState();
}

class _SelectSeatsScreenState extends State<SelectSeatsScreen> {
  late final bus = widget.tripData.busLayout;
  late final int totalGridCells = (bus.rows * bus.columns).toInt();
  //Mockup data from the database
  final List<int> _selectedSeats = [];
  List<String> _alreadyBookedSeats = [];
  int _seatCount = 0;
  late int theNumberOfPassangers = widget.numberOfPassengers;
  String currentBookingUserId = '';

  StreamSubscription<QuerySnapshot>? _liveSeatListener;
  Timer? _countDownTimer;
  int _secondsRemaining = 60;

  void _listenToLiveSeatSelection() {
    _liveSeatListener = FirebaseFirestore.instance
        .collection('selectedSeats')
        .where(widget.tripData.tripId)
        .snapshots()
        .listen((QuerySnapshot snapshot) {
          List<String> temporaryLock = [];

          for (var doc in snapshot.docs) {
            final data = doc.data() as Map<String, dynamic>;
            final Timestamp createdAt = data['created'] ?? Timestamp.now();
            final difference = DateTime.now()
                .difference(createdAt.toDate())
                .inMinutes;
            if (difference < 1) {
              List<dynamic> seats = data['seatNumbers'] ?? [];
              temporaryLock.addAll(seats.map((seat) => seat.toString()));
            }
            currentBookingUserId = data['userId'] ?? 'Invalid User';
          }
          if (mounted) {
            setState(() {
              _alreadyBookedSeats = temporaryLock;
              print(
                'Live seats updated, this is the current list of booked seats: $_alreadyBookedSeats',
              );
              print(currentBookingUserId);
            });
          }
        });
  }

  Future<void> _lockInSeatsOnCheckout() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return;
    }
    final locked = FirebaseFirestore.instance
        .collection('selectedSeats')
        .doc(); //When ever you select a seat using the same user, but for a different trip, it rewrites the other seats you selected. You need it to add to the database and not rewrite the already selected ones. that is why when you come back it does not show seats that are already selected
    await FirebaseFirestore.instance.runTransaction((transaction) async {
      transaction.set(locked, {
        'tripId': widget.tripData.tripId,
        'userId': user.uid,
        'seatNumbers': _selectedSeats,
        'createdAt': FieldValue.serverTimestamp(),
        'isConfirmed': false,
      });
    });

    _startLocalTimeOutLockCount();
  }

  void _clearDataOnSeatRevoked() {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return;
    }
    //If the seat is already booked there is need to clear the seat count and the selected seats in order to clear the price and all
    if (user.uid != currentBookingUserId) {
      for (var seat in _alreadyBookedSeats) {
        if (_selectedSeats.length > widget.numberOfPassengers) {
          theNumberOfPassangers--;
        }
        if (_seatCount != 0) {
          _seatCount--;
        }
        if (widget.numberOfPassengers != 0) {
          theNumberOfPassangers--;
        }
        _selectedSeats.remove(int.parse(seat));
      }
    }
  }

  void _startLocalTimeOutLockCount() {
    _countDownTimer?.cancel();
    _secondsRemaining = 60;

    _countDownTimer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (_secondsRemaining == 0) {
        timer.cancel();
        await _revokeSeatsAndKickOut();
      } else {
        setState(() {
          _secondsRemaining--;
        });
      }
    });
  }

  Future<void> _revokeSeatsAndKickOut() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return;
    }
    await FirebaseFirestore.instance
        .collection('selectedSeats')
        .doc(user.uid)
        .delete();

    _clearDataOnSeatRevoked();
    if (mounted) {
      _countDownTimer?.cancel();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Session expired! Your seats were released.')),
      );
      Navigator.popUntil(context, ModalRoute.withName('/selectSeats'));
    }
  }

  @override
  void initState() {
    super.initState();
    _listenToLiveSeatSelection();
    theNumberOfPassangers = widget.numberOfPassengers;
  }

  @override
  void dispose() {
    _liveSeatListener?.cancel();
    _countDownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print(theNumberOfPassangers);
    return Scaffold(
      backgroundColor: const Color(0xFFf8f9fa),
      appBar: AppBar(
        title: Text(
          'Select Seats',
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
        actions: <Widget>[
          TextButton(
            onPressed: () {
              // Handle profile button press
              setState(() {
                _selectedSeats.clear();
                _seatCount = 0;
              });
            },
            child: Text(
              'Clear',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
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
                border: Border.all(color: Color(0xFFCBD5E1)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 24,
                    offset: Offset(0, 8),
                  ),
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
                          borderRadius: BorderRadius.circular(24),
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
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Divider(height: 1),
                  SizedBox(height: 32),
                  Expanded(
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const ScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: bus.columns,
                        crossAxisSpacing: 1,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1,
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
                                        aisleIndices
                                            .where((int i) => i < currentColumn)
                                            .length) +
                                    1)
                                .toInt();
                        // Safety break check to protect bounds against extra trailing empty cell counts
                        if (seatNumber > bus.totalSeats) {
                          return const SizedBox.shrink();
                        }

                        final bool isBooked = _alreadyBookedSeats.contains(
                          seatNumber.toString(),
                        );

                        bool isSelected = _selectedSeats.contains(seatNumber);

                        return GestureDetector(
                          onTap: isBooked
                              ? null
                              : () {
                                  setState(() {
                                    if (isSelected) {
                                      //The order in which the seats are counted and in relation to the number of passengers, this order in which one decreases first first matters
                                      if (_selectedSeats.length >
                                          widget.numberOfPassengers) {
                                        theNumberOfPassangers--;
                                      }
                                      _seatCount--;
                                      _selectedSeats.remove(seatNumber);
                                    } else {
                                      //The order in which the seats are counted and in relation to the number of passengers, this order in which one increases first matters
                                      _seatCount++;
                                      _selectedSeats.add(seatNumber);

                                      if (_selectedSeats.length >
                                          widget.numberOfPassengers) {
                                        theNumberOfPassangers++;
                                      }
                                    }
                                  });
                                },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: isBooked
                                    ? const Color(0xFFE2E8F0)
                                    : isSelected
                                    ? const Color(0xFF1C3D6E)
                                    : const Color(0xFFE7E8E9),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: isBooked
                                      ? Colors.transparent
                                      : isSelected
                                      ? Color(0xFF1C3D6E)
                                      : Color(0xFFCBD5E1),
                                  width: 1,
                                ),
                              ),
                              child: isBooked
                                  ? Icon(
                                      Icons.close,
                                      size: 16,
                                      color: Colors.grey,
                                    )
                                  : Center(
                                      child: Text(
                                        '$seatNumber',
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: isSelected
                                                ? Colors.white
                                                : Color(0xFF1C3D6E),
                                          ),
                                        ),
                                      ),
                                    ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 32),
                  Divider(height: 1),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '$_seatCount seat(s)',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 13,
                          ),
                        ),
                      ),
                      Text(
                        'Rear',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Container(
            height: 200,
            width: double.infinity,
            padding: EdgeInsets.all(16),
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
              spacing: 5,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Selected seats',
                      style: GoogleFonts.plusJakartaSans(
                        textStyle: TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 13,
                        ),
                      ),
                    ),
                    Text(
                      'Total',
                      style: GoogleFonts.plusJakartaSans(
                        textStyle: TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Wrap(
                        children: _selectedSeats.asMap().entries.map((entry) {
                          int index = entry.key;
                          var selected = entry.value;
                          bool isLast =
                              index ==
                              _selectedSeats.length -
                                  1; //Check if it is the last item in the list

                          return Text(
                            isLast ? '$selected' : '$selected, ',
                            style: GoogleFonts.plusJakartaSans(
                              textStyle: TextStyle(
                                color: Color(0xFF1C3D6E),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    SizedBox(width: 25),
                    Text(
                      'K ${widget.tripData.tripPrice * _seatCount}', //To calculate the total price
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
                SizedBox(height: 16),
                FilledButton(
                  onPressed: () {
                    bool notEnoughSeatesSelected =
                        widget.numberOfPassengers > _seatCount;

                    if (_selectedSeats.isEmpty) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: const Color(0xFFFEEBEE),
                            behavior: SnackBarBehavior.floating,
                            content: Text(
                              'Please select a seat to continue.',
                              style: GoogleFonts.plusJakartaSans(
                                textStyle: TextStyle(
                                  color: Color(0xFFBC0101),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    } else if (notEnoughSeatesSelected) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: const Color(0xFFFEEBEE),
                            behavior: SnackBarBehavior.floating,
                            content: Text(
                              'You have ${widget.numberOfPassengers} passengers more than seats selected.',
                              style: GoogleFonts.plusJakartaSans(
                                textStyle: TextStyle(
                                  color: Color(0xFFBC0101),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    } else {
                      _lockInSeatsOnCheckout();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PassengerDetailsScreen(
                            tripData: widget.tripData,
                            selectedSeats: _selectedSeats,
                            numberOfPassengers: theNumberOfPassangers,
                            totalSeatPrice:
                                widget.tripData.tripPrice * _seatCount,
                          ),
                        ),
                      );
                    }
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(double.infinity, 60),
                    backgroundColor: Color(0xFF2D2974),
                    foregroundColor: Color(0xFFE7E8E9),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    'Comfirm Seats',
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

class AvailabilityCard extends StatelessWidget {
  const AvailabilityCard({super.key});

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
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
            ),
            SizedBox(width: 8),
            Text(
              'Available',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        SizedBox(width: 25),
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
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
              child: Icon(Icons.close, size: 16, color: Colors.grey),
            ),
            SizedBox(width: 8),
            Text(
              'Taken',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        SizedBox(width: 25),
        //Selected seats look like this
        Row(
          children: [
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Color(0xFF1C3D6E),
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
              child: Icon(Icons.check, size: 16, color: Colors.white),
            ),
            SizedBox(width: 8),
            Text(
              'Selected',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
