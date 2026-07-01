import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/components/bottom_nav_bar.dart';
import 'package:tiketi_plan_book_track/components/my_bookings_builder.dart';
import 'package:tiketi_plan_book_track/models/user_model.dart';

class MyBookingsScreen extends StatefulWidget {
  final bool fromBooking;
  const MyBookingsScreen({super.key, required this.fromBooking});
  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  UserModel? user;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (widget.fromBooking) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => BottomNavBar()),
            (route) => false,
          );
        } else {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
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
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => BottomNavBar()),
                (route) => false,
              );
            },
            icon: IconButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => BottomNavBar()),
                  (route) => false,
                );
              },
              icon: Icon(Icons.arrow_back, color: Color(0xFF1C3D6E)),
            ),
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
        body: DefaultTabController(
          length: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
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
                      child: Text(
                        'Upcoming',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    Tab(
                      child: Text(
                        'Past',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 8,
                        ),
                        child:
                            MyBookingsBuilder(), //pass the date to and the class will check if the ticket is past or upcoming
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 8,
                        ),
                        child:
                            MyBookingsBuilder(), //pass the date to and the class will check if the ticket is past or upcoming
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
