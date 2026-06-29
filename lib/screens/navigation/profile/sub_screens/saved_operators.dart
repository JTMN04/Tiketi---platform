import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tiketi_plan_book_track/models/user_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/bus_operator_screen.dart';
import 'package:tiketi_plan_book_track/models/operator_model.dart';
import 'package:tiketi_plan_book_track/data/trip_details_mockup_data.dart';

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
    profileUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCo3jfz6NR9IY0vr55lWcv3Ap3CuXin5gRp9A-a7nXmMRPv-QzAh8AQHhEXL5n_bc4PLindkykwTGGFgMepjLdHrBqjz8IbAh8RGTN0CeYaNe9TrYX87JoF5tAC15XSF2zkKloE7VpyBcX0fwDBoBOFN_VM6yB8Wkbo0d6_snnUuZn_MN8jH5YEPEp5thR32b9hvCSYoCYy3AAXx8PyYhgE4x2QsbOuUSFibDatJ-fgQsyfp3SUkiH_od8RWgjmI71lPvNSsONAR-OM',
  );

  Future<List<OperatorModel>> _getSavedOperatorListDetails() async {
    User? user = FirebaseAuth.instance.currentUser!;

    QuerySnapshot savedOperatorIdSubCollection = await FirebaseFirestore
        .instance
        .collection('users')
        .doc(user.uid)
        .collection('savedOperators')
        .get();

    if (savedOperatorIdSubCollection.docs.isEmpty) {
      return [];
    }

    List<String> savedOperatorIds = savedOperatorIdSubCollection.docs
        .map((doc) => doc.id.trim().toString())
        .toList();

    List<Future<DocumentSnapshot<Map<String, dynamic>>>>
    fetchFutures = savedOperatorIds.map(
      (id) {
        return FirebaseFirestore.instance
            .collection('busOperators')
            .doc(id)
            .get();
      },
    ).toList(); //Creates a list of ids from our subcollection of ids for a user

    List<DocumentSnapshot<Map<String, dynamic>>> savedOperatorDocs =
        await Future.wait(
          fetchFutures,
        ); //fires the network requests to fetch the docs at the same time

    List<OperatorModel> operationalOperatorDetails = [];
    for (var doc in savedOperatorDocs) {
      if (doc.exists && doc.data() != null) {
        OperatorModel data = OperatorModel.fromJson(doc);
        operationalOperatorDetails.add(data);
      }
    }

    return operationalOperatorDetails;
  }

  late Future<List<OperatorModel>> savedOperators;
  @override
  void initState() {
    super.initState();
    savedOperators = _getSavedOperatorListDetails();
  }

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
            backgroundImage: NetworkImage(_user.profileUrl),
          ),
          const SizedBox(width: 16),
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
                textStyle: const TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(height: 20),

            FutureBuilder<List<OperatorModel>>(
              future: savedOperators,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data == null) {
                  return SizedBox.shrink();
                }
                final List<OperatorModel> savedOperatorsList = snapshot.data!;
                print('$savedOperatorsList saved opss');
                return Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.vertical,
                    itemCount: savedOperatorsList.length,
                    itemBuilder: (context, index) {
                      final operator = savedOperatorsList[index];
                      print('$operator opss');

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    BusOperatorScreen(operatorId: operator.id),
                              ),
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 16,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Color(0xFFE9ECEF)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.12),
                                  blurRadius: 5,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              //Use ListTile Widget
                              spacing: 4,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 60,
                                      height: 55,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color: Color(0xFFCBD5E1),
                                        ),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(6),
                                        child: Image.network(
                                          operator.imgUrl,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 16),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      spacing: 4,
                                      children: [
                                        Text(
                                          operator.operatorName,
                                          style: GoogleFonts.plusJakartaSans(
                                            textStyle: TextStyle(
                                              color: Color(0xFF2D2974),
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              color: Colors.amberAccent,
                                            ),
                                            Text(
                                              '${operator.rating}',
                                              style:
                                                  GoogleFonts.plusJakartaSans(),
                                            ),
                                            SizedBox(width: 8),
                                            Text(
                                              '(${operator.reviews} reviews)',
                                              style:
                                                  GoogleFonts.plusJakartaSans(
                                                    textStyle: TextStyle(
                                                      color: Color(
                                                        0xFF1C3D6E,
                                                      ).withValues(alpha: 0.7),
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10),
                                BuildBusAnemitieshistoryChips(
                                  busAmenities: operator.busAmenities,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class BuildBusAnemitieshistoryChips extends StatelessWidget {
  const BuildBusAnemitieshistoryChips({super.key, required this.busAmenities});

  final List<String> busAmenities;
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

  @override
  Widget build(BuildContext context) {
    if (busAmenities.isEmpty) {
      return const SizedBox.shrink();
    }
    return Wrap(
      spacing: 8,
      alignment: WrapAlignment.start,
      children: busAmenities.map((amenity) {
        return Icon(
          _getAmenityIcon(amenity),
          color: Color(0xFF43474F),
          size: 20,
        );
      }).toList(),
    );
  }
}
