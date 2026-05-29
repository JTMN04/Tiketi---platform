import 'package:flutter/material.dart';
import 'package:tiketi_plan_book_track/components/bottom_nav_bar.dart';
import 'package:tiketi_plan_book_track/screens/booking_comfirmation_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tiketi',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Color(0xFF1C3D6E)),
      ),
      home: const BottomNavBar(),
    );
  }
}