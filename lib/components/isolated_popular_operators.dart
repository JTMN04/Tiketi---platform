//This file is isolated because whenever data loads from the storage of the phone, it triggers setstate, and so the screen blinks because the screen was already built, set state rebuilds when data loads.
import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/models/operator_model.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/bus_operator_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tiketi_plan_book_track/models/operator_model.dart';

class IsolatedPopularOperators extends StatefulWidget {
  final Future<QuerySnapshot<Map<String, dynamic>>> popularOperators;
  const IsolatedPopularOperators({super.key, required this.popularOperators});

  @override
  State<IsolatedPopularOperators> createState() =>
      _IsolatedPopularOperatorsState();
}

class _IsolatedPopularOperatorsState extends State<IsolatedPopularOperators> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Popular Operators',
            style: GoogleFonts.inter(
              textStyle: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF191c1d),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 175,
          child: PopularOperatorsCard(
            key: const PageStorageKey('popular_operators_list'),
            popularOperators: widget.popularOperators,
          ),
        ),
      ],
    );
  }
}

class PopularOperatorsCard extends StatefulWidget {
  final Future<QuerySnapshot<Map<String, dynamic>>> popularOperators;
  const PopularOperatorsCard({super.key, required this.popularOperators});

  @override
  State<PopularOperatorsCard> createState() => _PopularOperatorsCardState();
}

class _PopularOperatorsCardState extends State<PopularOperatorsCard> {
  bool _isLoading = true;
  StreamSubscription<User?>? _authSubscription;
  bool _isFirebaseReady = false;

  @override
  void initState() {
    super.initState();
    _authSubscription = FirebaseAuth.instance.authStateChanges().listen((
      User? user,
    ) {
      if (user != null && mounted) {
        setState(() {
          _isFirebaseReady = true;
        });
      }
    });
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isFirebaseReady) {
      _isLoading = true;
    }
    return FutureBuilder<QuerySnapshot<Map<String, dynamic>>>(
      future: widget.popularOperators,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          _isLoading = true;
        }
        if (snapshot.hasData && snapshot.data!.docs.isEmpty) {
          return SizedBox.shrink();
        }
        if (snapshot.hasData ||
            snapshot.connectionState == ConnectionState.done) {
          _isLoading = false;
        }

        final List<OperatorModel> popularOperators =
            snapshot.hasData &&
                snapshot.data != null &&
                snapshot.data!.docs.isNotEmpty
            ? snapshot.data!.docs.map((operatorJson) {
                return OperatorModel.fromJson(operatorJson);
              }).toList()
            : List.generate(5, (index) => OperatorModel.dummy());

        return Skeletonizer(
          enabled: _isLoading,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: popularOperators.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 8,
                ),
                child: GestureDetector(
                  onTap: () {
                    print(popularOperators[index].id);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BusOperatorScreen(
                          operatorId: popularOperators[index].id,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16),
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
                                border: Border.all(color: Color(0xFFCBD5E1)),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: Image.network(
                                  popularOperators[index].imgUrl,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(width: 16),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 4,
                              children: [
                                Text(
                                  popularOperators[index].operatorName,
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
                                    Icon(Icons.star, color: Colors.amberAccent),
                                    Text(
                                      '${popularOperators[index].rating}',
                                      style: GoogleFonts.plusJakartaSans(),
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      '(${popularOperators[index].reviews} reviews)',
                                      style: GoogleFonts.plusJakartaSans(
                                        textStyle: TextStyle(
                                          color: Color(
                                            0xFF1C3D6E,
                                          ).withValues(alpha: 0.7),
                                          fontWeight: FontWeight.w400,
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
                          busAmenities: popularOperators[index].busAmenities,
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
