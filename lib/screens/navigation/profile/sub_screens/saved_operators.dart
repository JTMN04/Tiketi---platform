import 'package:flutter/material.dart';
import 'package:tiketi_plan_book_track/models/user_model.dart';
import 'package:google_fonts/google_fonts.dart';

class SavedOperatorsScreen extends StatefulWidget {
  const SavedOperatorsScreen({super.key});

  @override
  State<SavedOperatorsScreen> createState() => _SavedOperatorsScreenState();
}

class _SavedOperatorsScreenState extends State<SavedOperatorsScreen> {
  //To mimic data from the database
  final _user = UserModel(
    fullName: 'Justin Towa', 
    uid: '', 
    email: 'tiketiUser@gmail.com', 
    phoneNumber: '+260 970212345',
    profileUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCo3jfz6NR9IY0vr55lWcv3Ap3CuXin5gRp9A-a7nXmMRPv-QzAh8AQHhEXL5n_bc4PLindkykwTGGFgMepjLdHrBqjz8IbAh8RGTN0CeYaNe9TrYX87JoF5tAC15XSF2zkKloE7VpyBcX0fwDBoBOFN_VM6yB8Wkbo0d6_snnUuZn_MN8jH5YEPEp5thR32b9hvCSYoCYy3AAXx8PyYhgE4x2QsbOuUSFibDatJ-fgQsyfp3SUkiH_od8RWgjmI71lPvNSsONAR-OM'
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8f9fa),
      appBar: AppBar(
        title: Text(
          'Saved Operators',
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
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            Text(
              'Your favourite travel partners for a seamless travel experience.',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 16,
                )
              ),
            ),
            const SizedBox(height: 20,),

          ],
        ),
      ),
    );
  }
}

