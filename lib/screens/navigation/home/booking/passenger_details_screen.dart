import 'package:flutter/material.dart';
import 'package:tiketi_plan_book_track/models/user_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/booking/payment_screen.dart';
import 'package:tiketi_plan_book_track/models/passengers_model.dart';

class PassengerDetailsScreen extends StatefulWidget {
  final dynamic tripData;
  final List<int> selectedSeats;
  final int numberOfPassengers;
  final double totalSeatPrice;

  const PassengerDetailsScreen({
    super.key,
    required this.tripData,
    required this.selectedSeats,
    required this.numberOfPassengers,
    required this.totalSeatPrice,
  });

  @override
  State<PassengerDetailsScreen> createState() => _PassengerDetailsScreenState();
}

class _PassengerDetailsScreenState extends State<PassengerDetailsScreen> {
  late Future<UserModel?> userFuture;
  UserModel? user;
  final List<TextEditingController> _fullNameControllers =
      []; //To store dynamically generated text field controllers
  final List<TextEditingController> _phoneNumberControllers = [];
  final TextEditingController _emailController = TextEditingController();
  final List<bool> _isChecked = []; // To check state of copy details checkbox
  final List<PassengersModel> passengerDetails = [];
  String errorMassage = '';
  bool isSubmited = false;

  //To show the error corespoding to the empty field
  void showErrorMassage(String errorMassage) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFFFEEBEE),
          behavior: SnackBarBehavior.floating,
          content: Text(
            errorMassage,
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
  }

  //To put together passenger
  void compilePassengerDetails() {
    for (var i = 0; i < widget.numberOfPassengers; i++) {
      passengerDetails.add(
        PassengersModel(
          fullName: _fullNameControllers[i].text.trim(),
          email: i == 0 ? _emailController.text.trim() : '',
          phoneNumber: '+260 ${_phoneNumberControllers[i].text.trim()}',
          seatNumber: widget.selectedSeats[i],
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < widget.numberOfPassengers; i++) {
      //Generate one controller per passenger
      _fullNameControllers.add(TextEditingController());
      _phoneNumberControllers.add(TextEditingController());
      _isChecked.add(false);
    }
    userFuture = UserModel.fetchUser();
  }

  @override
  void dispose() {
    for (var controller in _fullNameControllers) {
      controller.dispose();
    }
    for (var controller in _phoneNumberControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8f9fa),
      appBar: AppBar(
        title: Text(
          'Passenger Details',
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
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(
              user?.profileUrl ??
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuCo3jfz6NR9IY0vr55lWcv3Ap3CuXin5gRp9A-a7nXmMRPv-QzAh8AQHhEXL5n_bc4PLindkykwTGGFgMepjLdHrBqjz8IbAh8RGTN0CeYaNe9TrYX87JoF5tAC15XSF2zkKloE7VpyBcX0fwDBoBOFN_VM6yB8Wkbo0d6_snnUuZn_MN8jH5YEPEp5thR32b9hvCSYoCYy3AAXx8PyYhgE4x2QsbOuUSFibDatJ-fgQsyfp3SUkiH_od8RWgjmI71lPvNSsONAR-OM',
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
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: FutureBuilder(
                future: userFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data == null) {
                    const SizedBox.shrink();
                  }
                  final user = snapshot.data!;

                  return ListView.builder(
                    itemCount: widget.numberOfPassengers + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return TripDetailsCard(widget: widget);
                      }

                      final numberOfPassengersIndex = index - 1;

                      if (numberOfPassengersIndex == 0) {
                        _fullNameControllers[numberOfPassengersIndex].text =
                            user.fullName;
                        _phoneNumberControllers[numberOfPassengersIndex].text =
                            user.phoneNumber;
                        _emailController.text = user.email;
                      }

                      return Container(
                        margin: EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          shape: BoxShape.rectangle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 8,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.person_outlined,
                                  color: Color(0xFF1C3D6E),
                                ),
                                SizedBox(width: 8),
                                RichText(
                                  text: TextSpan(
                                    style: GoogleFonts.plusJakartaSans(
                                      textStyle: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF1C3D6E),
                                      ),
                                    ),
                                    children: [
                                      TextSpan(
                                        text:
                                            'Passenger  ${numberOfPassengersIndex + 1}',
                                      ),
                                      if (numberOfPassengersIndex == 0)
                                        TextSpan(
                                          text: ' (Primary Contact)',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.normal,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                Spacer(),
                                if (numberOfPassengersIndex > 0)
                                  Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Color(0xFFEDEEEF),
                                      borderRadius: BorderRadius.circular(6),
                                      shape: BoxShape.rectangle,
                                    ),
                                    child: Text(
                                      'Seat ${widget.selectedSeats[numberOfPassengersIndex]}',
                                      style: GoogleFonts.plusJakartaSans(
                                        textStyle: TextStyle(
                                          color: Color(0xFF1C3D6E),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(height: 20),
                            Divider(height: 0.1),
                            SizedBox(height: 20),
                            TextField(
                              controller:
                                  _fullNameControllers[numberOfPassengersIndex],
                              obscureText: false,
                              decoration: const InputDecoration(
                                filled: true,
                                fillColor: Color(0xFFf3f4f5),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFFf3f4f5),
                                  ),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(12),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(12),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(0xFF2D2974),
                                    width: 2,
                                  ),
                                ),
                                prefixIcon: Icon(
                                  Icons.badge_outlined,
                                  size: 20,
                                ),
                                labelText: 'Full Name',
                              ),
                            ),
                            if (numberOfPassengersIndex == 0)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 16),
                                  TextField(
                                    controller: _emailController,
                                    obscureText: false,
                                    decoration: const InputDecoration(
                                      filled: true,
                                      fillColor: Color(0xFFf3f4f5),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0xFFf3f4f5),
                                        ),
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(12),
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(12),
                                        ),
                                        borderSide: BorderSide(
                                          color: Color(0xFF2D2974),
                                          width: 2,
                                        ),
                                      ),
                                      prefixIcon: Icon(
                                        Icons.mail_outlined,
                                        size: 20,
                                      ),
                                      labelText: 'Email Address',
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text("We'll send your e-ticket here."),
                                ],
                              ),
                            SizedBox(height: 16),
                            TextField(
                              controller:
                                  _phoneNumberControllers[numberOfPassengersIndex],
                              obscureText: false,
                              decoration: const InputDecoration(
                                filled: true,
                                fillColor: Color(0xFFf3f4f5),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0xFFf3f4f5),
                                  ),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(12),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(12),
                                  ),
                                  borderSide: BorderSide(
                                    color: Color(0xFF2D2974),
                                    width: 2,
                                  ),
                                ),
                                prefixIcon: Icon(Icons.call_outlined, size: 20),
                                prefixText: '+260 | ',
                                labelText: 'Phone Number',
                              ),
                            ),
                            if (numberOfPassengersIndex > 0)
                              Row(
                                children: [
                                  Checkbox(
                                    checkColor: Colors.white,
                                    fillColor: WidgetStateColor.resolveWith((
                                      Set<WidgetState> states,
                                    ) {
                                      if (states.contains(
                                        WidgetState.selected,
                                      )) {
                                        return const Color(0xFF1C3D6E);
                                      }
                                      return Colors.white;
                                    }),
                                    side: WidgetStateBorderSide.resolveWith((
                                      Set<WidgetState> states,
                                    ) {
                                      if (states.contains(
                                        WidgetState.selected,
                                      )) {
                                        return const BorderSide(
                                          color: Color(0xFF1C3D6E),
                                          width: 2.0,
                                        );
                                      }
                                      return const BorderSide(
                                        color: Colors.grey,
                                        width: 2.0,
                                      );
                                    }),
                                    value: _isChecked[numberOfPassengersIndex],
                                    onChanged: (bool? value) {
                                      setState(() {
                                        _isChecked[numberOfPassengersIndex] =
                                            value ?? false;
                                        if (_isChecked[numberOfPassengersIndex]) {
                                          _phoneNumberControllers[numberOfPassengersIndex]
                                                  .text =
                                              _phoneNumberControllers[0].text;
                                        } else {
                                          _phoneNumberControllers[numberOfPassengersIndex]
                                                  .text =
                                              '';
                                        }
                                      });
                                    },
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'Use primary phone',
                                    style: GoogleFonts.plusJakartaSans(
                                      textStyle: TextStyle(
                                        color: Color(0xFF1C3D6E),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      );
                    },
                  );
                },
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
                    for (int i = 0; i < widget.numberOfPassengers; i++) {
                      if (_fullNameControllers[i].text.trim().isEmpty) {
                        errorMassage = i == 0
                            ? 'Primary contact full name field empty.'
                            : 'Passenger ${i + 1} full name field empty.';
                        showErrorMassage(errorMassage);
                        break;
                      } else if (_phoneNumberControllers[i].text
                          .trim()
                          .isEmpty) {
                        errorMassage = i == 0
                            ? 'Primary contact phone field empty.'
                            : 'Passenger ${i + 1} phone field empty.';
                        showErrorMassage(errorMassage);
                        break;
                      } else if (_emailController.text.isEmpty) {
                        errorMassage = 'Primary contact email field empty.';
                        showErrorMassage(errorMassage);
                        break;
                      } else {
                        errorMassage = '';
                      }
                    }
                    if (errorMassage.isEmpty) {
                      if (!isSubmited) {
                        //To prevent multiple submission when the user click the button multiple times before the navigation happens
                        compilePassengerDetails();
                        isSubmited = true;
                      }
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PaymentScreen(
                            totalSeatPrice: widget.totalSeatPrice,
                            tripData: widget.tripData,
                            passengerDetails: passengerDetails,
                          ),
                        ),
                      );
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
                    'Continue to Payment',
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

class TripDetailsCard extends StatelessWidget {
  const TripDetailsCard({super.key, required this.widget});

  final PassengerDetailsScreen widget;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.symmetric(vertical: 13, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        shape: BoxShape.rectangle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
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
                  fontWeight: FontWeight.w500,
                ),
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
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            trailing: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Color(0xFFEDEEEF),
                borderRadius: BorderRadius.circular(6),
                shape: BoxShape.rectangle,
              ),
              child: Text(
                '${widget.selectedSeats.length} seat(s)',
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 13),
          Divider(height: 0.12),
          SizedBox(height: 13),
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
                      color: Color(0xFF1C3D6E),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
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
                        shape: BoxShape.circle,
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
                          bool isLast =
                              index == widget.selectedSeats.length - 1;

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
