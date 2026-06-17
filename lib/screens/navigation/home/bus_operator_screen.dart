import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/models/operator_model.dart';

//For the menue on th top right
enum SampleItem { itemOne, itemTwo, itemThree }

class BusOperatorScreen extends StatefulWidget {
  final String operatorId;

  const BusOperatorScreen({super.key, required this.operatorId});

  @override
  State<BusOperatorScreen> createState() => _BusOperatorScreenState();
}

class _BusOperatorScreenState extends State<BusOperatorScreen> {
  String errorMessage = '';
  bool _isSavedOnFirebaseFirestore = false;
  SampleItem? selectedItem;

  IconData _getAmenityIcon(String amenityText) {
    switch (amenityText) {
      case 'wifi':
        return Icons.wifi_outlined;
      case 'power':
        return Icons.power_outlined;
      case 'ac_unit':
        return Icons.ac_unit_outlined;
      case 'snacks':
        return Icons.restaurant_menu_outlined;
      default:
        return Icons.cancel_outlined;
    }
  }

  //To save the operator to the database
  Future<void> _saveOperator() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        var savedReference = FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('savedOperators')
            .doc(widget.operatorId);
        var docSnapshot = await savedReference.get();
        if (docSnapshot.exists) {
          savedReference.delete();
          setState(() {
            _isSavedOnFirebaseFirestore = false;
          });
        } else {
          await savedReference.set({
            'operatorId': widget.operatorId,
            'savedAt': FieldValue.serverTimestamp(),
          });
        }
      } on FirebaseException catch (e) {
        print(e.code);
        if (e.code == 'unavailable') {
          errorMessage =
              'Failed to save operator. Check internet connection and try again';
        }
        setState(() {
          _isSavedOnFirebaseFirestore = false;
        });
      }
    }
  }

  //Incase of an error, since context cannot be used in an async function
  void _firestoreErrorHandle() {
    if (errorMessage.isNotEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(errorMessage)));
      }
    }
  }

  //To check if the user has already saved the operator before
  Future<void> _isOperatorSaved() async {
    User? user = FirebaseAuth.instance.currentUser!;
    try {
      var isSavedReference = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('savedOperators')
          .doc(widget.operatorId);
      var docSnapshot = await isSavedReference.get();
      if (docSnapshot.exists) {
        _isSavedOnFirebaseFirestore = true;
      }
    } catch (e) {
      print(e);
    }
  }

  late Future<DocumentSnapshot<Map<String, dynamic>>> busOperator;
  @override
  void initState() {
    super.initState();
    //Fetch the operator details by id as the page just starts
    busOperator = FirebaseFirestore.instance
        .collection('busOperators')
        .doc(widget.operatorId)
        .get();
    _isOperatorSaved();
  }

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
        actions: [
          PopupMenuButton<SampleItem>(
            initialValue: selectedItem,
            onSelected: (SampleItem item) {
              setState(() async {
                selectedItem = item;
                if (selectedItem == SampleItem.itemOne) {
                  setState(() {
                    _isSavedOnFirebaseFirestore = true;
                  });
                  await _saveOperator();
                  _firestoreErrorHandle();
                }
              });
            },
            itemBuilder: (BuildContext context) {
              return <PopupMenuEntry<SampleItem>>[
                PopupMenuItem<SampleItem>(
                  value: SampleItem.itemOne,
                  child: Row(
                    spacing: 8,
                    children: [
                      if (!_isSavedOnFirebaseFirestore) ...[
                        Icon(
                          Icons.favorite_border_outlined,
                          color: Color(0xFF1C3D6E),
                        ),
                      ] else ...[
                        Icon(Icons.favorite, color: Colors.redAccent),
                      ],
                      Text(
                        _isSavedOnFirebaseFirestore
                            ? 'Usave Operator'
                            : 'Save Operator',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuItem<SampleItem>(
                  value: SampleItem.itemTwo,
                  child: Row(
                    spacing: 8,
                    children: [
                      Icon(Icons.share_outlined, color: Color(0xFF1C3D6E)),
                      Text(
                        'Share Operator',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuItem<SampleItem>(
                  value: SampleItem.itemThree,
                  child: Row(
                    spacing: 8,
                    children: [
                      Icon(
                        Icons.rate_review_outlined,
                        color: Color(0xFF1C3D6E),
                      ),
                      Text(
                        'Rate Operator',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ];
            },
          ),
        ],
        elevation: 0,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: FutureBuilder(
        future: busOperator,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return Center(
              child: Text(
                'Bus operator does not exist.',
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }

          final operatorDetails = OperatorModel.fromJson(snapshot.data!);

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(16),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            backgroundImage: NetworkImage(
                              operatorDetails.imgUrl,
                            ),
                            radius: 55,
                          ),
                          if (_isSavedOnFirebaseFirestore)
                            Positioned(
                              bottom: 1,
                              right: 1,
                              child: Icon(
                                Icons.favorite,
                                color: Colors.redAccent,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        operatorDetails.operatorName,
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E),
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: [
                          Icon(Icons.star, color: Colors.amber),
                          Text(
                            operatorDetails.rating.toString(),
                            style: GoogleFonts.plusJakartaSans(
                              textStyle: TextStyle(
                                color: Color(0xFF1C3D6E),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Text(
                            '(${operatorDetails.reviews} reviews)',
                            style: GoogleFonts.plusJakartaSans(
                              textStyle: TextStyle(
                                color: Color(0xFF1C3D6E).withValues(alpha: 0.7),
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Wrap(
                  runSpacing: 8,
                  direction: Axis.horizontal,
                  spacing: 8,
                  children: operatorDetails.busAmenities.map((amenity) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 4,
                        children: [
                          Icon(
                            _getAmenityIcon(amenity),
                            color: Color(0xFF1C3D6E),
                          ),
                          Text(
                            amenity.contains('_')
                                ? amenity.replaceAll('_', ' ')
                                : amenity,
                            style: GoogleFonts.plusJakartaSans(
                              textStyle: TextStyle(
                                color: Color(0xFF1C3D6E),
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 22),
                const Divider(),
                const SizedBox(height: 16),
                Text(
                  'About Us',
                  style: GoogleFonts.plusJakartaSans(
                    textStyle: TextStyle(
                      color: Color(0xFF1C3D6E),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  operatorDetails.bio ?? '',
                  style: GoogleFonts.plusJakartaSans(
                    textStyle: TextStyle(
                      color: Color(0xFF1C3D6E).withValues(alpha: 0.8),
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 16),
                Text(
                  'Contact Information',
                  style: GoogleFonts.plusJakartaSans(
                    textStyle: TextStyle(
                      color: Color(0xFF1C3D6E),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  spacing: 8,
                  children: [
                    Icon(Icons.phone_outlined, color: Color(0xFF1C3D6E)),
                    Text(
                      operatorDetails.phoneNumber ?? '',
                      style: GoogleFonts.plusJakartaSans(
                        textStyle: TextStyle(
                          color: Color(0xFF1C3D6E).withValues(alpha: 0.8),
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                if (operatorDetails.email != '') ...[
                  Row(
                    spacing: 8,
                    children: [
                      Icon(Icons.email_outlined, color: Color(0xFF1C3D6E)),
                      Text(
                        '${operatorDetails.email}',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E).withValues(alpha: 0.8),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  SizedBox.shrink(),
                ],
                SizedBox(height: 12),
                if (operatorDetails.website != '') ...[
                  Row(
                    spacing: 8,
                    children: [
                      Icon(Icons.web_outlined, color: Color(0xFF1C3D6E)),
                      Text(
                        '${operatorDetails.website}',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E).withValues(alpha: 0.8),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  SizedBox.shrink(),
                ],
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    onPressed: () {},
                    style: FilledButton.styleFrom(
                      backgroundColor: Color(0xFF2D2974),
                      foregroundColor: Color(0xFFE7E8E9),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      'Book a Ticket',
                      style: GoogleFonts.plusJakartaSans(
                        textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
