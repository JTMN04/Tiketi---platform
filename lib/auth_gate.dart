import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tiketi_plan_book_track/components/bottom_nav_bar.dart';
import 'package:tiketi_plan_book_track/screens/authentication/login_screen.dart';
import 'package:tiketi_plan_book_track/screens/authentication/on_error.dart';

import 'package:tiketi_plan_book_track/data/trip_details_mockup_data.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  @override
  Widget build(BuildContext context) {
    print('working');
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        TripDatabaseSeeder();
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return const OnErrorScreen();
        }
        if (snapshot.hasData) {
          print('user is logged in');
          return const BottomNavBar();
        }

        return const LoginScreen();
      },
    );
  }
}
