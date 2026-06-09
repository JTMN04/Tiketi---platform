import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/models/user_model.dart';
import 'package:tiketi_plan_book_track/models/operator_model.dart';

//For the menue on th top right
enum SampleItem {
  itemOne,
  itemTwo,
  itemThree
}

class BusOperatorScreen extends StatefulWidget{
  final String operatorId;

  const BusOperatorScreen({
    super.key,
    required this.operatorId,
  });

  @override
  State<BusOperatorScreen> createState() => _BusOperatorScreenState();
}

class _BusOperatorScreenState extends State<BusOperatorScreen> {

  SampleItem? selectedItem; 

  IconData _getAmenityIcon(String amenityText) {
    switch(amenityText) {
      case 'wifi': return Icons.wifi_outlined;
      case 'power': return Icons.power_outlined;
      case 'ac_unit': return Icons.ac_unit_outlined;
      case 'snacks': return Icons.restaurant_menu_outlined;
      default: return Icons.cancel_outlined;
    }
  }

  late Future<DocumentSnapshot<Map<String, dynamic>>> busOperator;
  @override
  void initState() {
    super.initState();
    busOperator = FirebaseFirestore.instance
      .collection('busOperators')
      .doc(widget.operatorId)
      .get();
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
        actions: [
          PopupMenuButton<SampleItem>(
            initialValue: selectedItem,
            onSelected: (SampleItem item) {
              setState(() {
                selectedItem = item;
              });
            },
            itemBuilder: (BuildContext context) {
              return <PopupMenuEntry<SampleItem>> [
                PopupMenuItem<SampleItem>(
                  value: SampleItem.itemOne,
                  child: Row(
                    spacing: 8,
                    children: [
                      Icon(
                        Icons.save_outlined,
                        color: Color(0xFF1C3D6E),
                      ),
                      Text(
                        'Save Operator',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E),
                            fontSize: 14,
                            fontWeight: FontWeight.w500
                          )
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
                      Icon(
                        Icons.share_outlined,
                        color: Color(0xFF1C3D6E),
                      ),
                      Text(
                        'Share Operator',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E),
                            fontSize: 14,
                            fontWeight: FontWeight.w500
                          )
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
                            fontWeight: FontWeight.w500
                          )
                        ),
                      ),
                    ],
                  ),
                )
              ];
            },
          )
        ],
        elevation: 0,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,   
        surfaceTintColor: Colors.transparent,
      ),
      body: FutureBuilder(
        future: busOperator,
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          if(!snapshot.hasData || !snapshot.data!.exists) {
            return Center(
              child: Text(
                'Bus operator does not exist.',
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 18,
                    fontWeight: FontWeight.w500
                  )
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
                      CircleAvatar(
                        backgroundImage: NetworkImage(operatorDetails.imgUrl),
                        radius: 55,
                      ),
                      const SizedBox(height: 16,),
                      Text(
                        operatorDetails.operatorName,
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E),
                            fontSize: 22,
                            fontWeight: FontWeight.bold
                          )
                        ),
                      ),
                      const SizedBox(height: 8,),
                      Wrap(
                        spacing: 8,
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.amber,
                          ),
                          Text(
                            operatorDetails.rating.toString(),
                            style: GoogleFonts.plusJakartaSans(
                              textStyle: TextStyle(
                                color: Color(0xFF1C3D6E),
                                fontSize: 16,
                                fontWeight: FontWeight.w500
                              )
                            ),
                          ),
                          Text(
                            '(${operatorDetails.reviews} reviews)',
                            style: GoogleFonts.plusJakartaSans(
                              textStyle: TextStyle(
                                color: Color(0xFF1C3D6E).withValues(alpha: 0.7),
                                fontSize: 14,
                                fontWeight: FontWeight.w400
                              )
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 22,),
                Wrap(
                  runSpacing: 8,
                  direction: Axis.horizontal,
                  spacing: 8,
                  children: operatorDetails.busAmenities.map((amenity) {
                    return Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
                            amenity.contains('_')? amenity.replaceAll('_', ' '): amenity,
                            style: GoogleFonts.plusJakartaSans(
                              textStyle: TextStyle(
                                color: Color(0xFF1C3D6E),
                                fontSize: 16,
                                fontWeight: FontWeight.w500
                              )
                            ),
                          ),
                        ]
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 22,),
                const Divider(),
                const SizedBox(height: 16,),
                Text(
                  'About Us',
                  style: GoogleFonts.plusJakartaSans(
                    textStyle: TextStyle(
                      color: Color(0xFF1C3D6E),
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    )
                  ),
                ),
                const SizedBox(height: 8,),
                Text(
                  operatorDetails.bio,
                  style: GoogleFonts.plusJakartaSans(
                    textStyle: TextStyle(
                      color: Color(0xFF1C3D6E).withValues(alpha: 0.8),
                      fontSize: 14,
                      fontWeight: FontWeight.w400
                    )
                  ),
                ),
                const SizedBox(height: 16,),
                const Divider(),
                const SizedBox(height: 16,),
                Text(
                  'Contact Information',
                  style: GoogleFonts.plusJakartaSans(
                    textStyle: TextStyle(
                      color: Color(0xFF1C3D6E),
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    )
                  ),
                ),
                const SizedBox(height: 12,),
                Row(
                  spacing: 8,
                  children: [
                    Icon(
                      Icons.phone_outlined,
                      color: Color(0xFF1C3D6E),
                    ),
                    Text(
                      operatorDetails.phoneNumber,
                      style: GoogleFonts.plusJakartaSans(
                        textStyle: TextStyle(
                          color: Color(0xFF1C3D6E).withValues(alpha: 0.8),
                          fontSize: 14,
                          fontWeight: FontWeight.w400
                        )
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12,),
                if(operatorDetails.email != '') ...[
                    Row(
                    spacing: 8,
                    children: [
                      Icon(
                        Icons.email_outlined,
                        color: Color(0xFF1C3D6E),
                      ),
                      Text(
                        '${operatorDetails.email}',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E).withValues(alpha: 0.8),
                            fontSize: 14,
                            fontWeight: FontWeight.w400
                          )
                        ),
                      ),
                    ]
                  ),
                ] else ...[
                  SizedBox.shrink()
                ],
                SizedBox(height: 12,),
                if(operatorDetails.website != '') ...[
                    Row(
                    spacing: 8,
                    children: [
                      Icon(
                        Icons.web_outlined,
                        color: Color(0xFF1C3D6E),
                      ),
                      Text(
                        '${operatorDetails.website}',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E).withValues(alpha: 0.8),
                            fontSize: 14,
                            fontWeight: FontWeight.w400
                          )
                        ),
                      ),
                    ],
                  )
                ] else ...[
                  SizedBox.shrink()
                ],
                const SizedBox(height: 22,),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    onPressed: () {
                  
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: Color(0xFF2D2974),
                      foregroundColor: Color(0xFFE7E8E9),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)
                      )
                    ),
                    child: Text(
                      'Book a Ticket',
                      style: GoogleFonts.plusJakartaSans(
                        textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        )
                      ),
                    )
                  ),
                )
              ],
            ),
          );
        }
      ),
    );
  }
}