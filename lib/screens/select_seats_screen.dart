import 'package:flutter/material.dart';
import 'package:tiketi_plan_book_track/models/user_model.dart';
import 'package:google_fonts/google_fonts.dart';

class SelectSeatsScreen extends StatefulWidget {
  const SelectSeatsScreen({super.key});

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(_user.profileUrl),
          ),
          const SizedBox(width: 16,),
        ],
        elevation: 0,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,   
        surfaceTintColor: Colors.transparent,
      ),
      body: Center(
        child: Text('Seat selection will be implemented here.'),
      ),
    );
  }
}