import 'package:flutter/material.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/home_screen.dart';
import 'package:tiketi_plan_book_track/Screens/navigation/profile/profile_screen.dart';
import 'package:tiketi_plan_book_track/screens/navigation/tracking/trips_available_for_tracking_screen.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _NavigationBarState();
}

class _NavigationBarState extends State<BottomNavBar> {
  int currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
        indicatorColor: Color(0xFF1C3D6E),
        selectedIndex: currentPageIndex,
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(color: Colors.white, Icons.home_filled),
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            selectedIcon: Icon(color: Colors.white, Icons.location_on),
            icon: Icon(Icons.location_on_outlined),
            label: 'Track',
          ),
          NavigationDestination(
            selectedIcon: Icon(color: Colors.white, Icons.person),
            icon: Icon(Icons.person_outlined),
            label: 'Profile',
          ),
        ],
      ),
      body: <Widget>[
        const HomeScreen(title: 'Tiketi Home Page'), //Home page
        const TripsAvailableForTrackingScreen(),
        const ProfileScreen(title: 'Tiketi Profile Page'),
      ][currentPageIndex],
    );
  }
}
