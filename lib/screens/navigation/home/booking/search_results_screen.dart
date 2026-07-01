import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/models/user_model.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/booking/select_seats_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import 'package:tiketi_plan_book_track/models/trip_details_model.dart';

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({
    super.key,
    required this.from,
    required this.to,
    required this.selectedDate,
  });

  final String from;
  final String to;
  final DateTime? selectedDate;

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  //To mimic data from the database
  final _user = UserModel(
    fullName: 'Justin Towa',
    uid: '',
    email: 'tiketiUser@gmail.com',
    phoneNumber: '+260 970212345',
    profileUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCo3jfz6NR9IY0vr55lWcv3Ap3CuXin5gRp9A-a7nXmMRPv-QzAh8AQHhEXL5n_bc4PLindkykwTGGFgMepjLdHrBqjz8IbAh8RGTN0CeYaNe9TrYX87JoF5tAC15XSF2zkKloE7VpyBcX0fwDBoBOFN_VM6yB8Wkbo0d6_snnUuZn_MN8jH5YEPEp5thR32b9hvCSYoCYy3AAXx8PyYhgE4x2QsbOuUSFibDatJ-fgQsyfp3SUkiH_od8RWgjmI71lPvNSsONAR-OM',
  );

  // final List<String> _allAvailableFilters = [
  // 'Cheapest','Most Expensive', 'Early Morning',
  // 'Morning', 'Afternoon', 'Night', 'Outlets', 'Wi-Fi',
  // 'Tv', 'Snacks', 'Any', 'Few seats left', 'Plenty seats'
  // ];
  final List<String> _activeFilters = ['Cheapest', 'Early Morning', 'Outlets'];

  //To toggle between active and not active filter
  // void _toggleFilter(String filterName) {
  //   setState(() {
  //     if(_activeFilters.contains(filterName)) {
  //       _activeFilters.remove(filterName);
  //     } else {
  //       _activeFilters.add(filterName);
  //     }
  //   });
  // }

  int _numberOfPassengers = 1;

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

  Widget _getAvailability(int seatsAvailible) {
    if (seatsAvailible < 5 && seatsAvailible > -1) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Row(
          children: [
            Icon(Icons.error, color: Color(0xFFBC0101), size: 16),
            SizedBox(width: 4),
            Text(
              'Selling fast ($seatsAvailible seats left)',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(color: Color(0xFFBC0101), fontSize: 13),
              ),
            ),
          ],
        ),
      );
    } else if (seatsAvailible < 10 && seatsAvailible >= 5) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Row(
          children: [
            Icon(Icons.warning, color: Colors.orange, size: 16),
            SizedBox(width: 4),
            Text(
              'Only $seatsAvailible seats available',
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(color: Colors.orange, fontSize: 13),
              ),
            ),
          ],
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: Color(0xFF007741), size: 16),
          SizedBox(width: 4),
          Text(
            '$seatsAvailible seats available',
            style: GoogleFonts.plusJakartaSans(
              textStyle: TextStyle(color: Color(0xFF007741), fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Future<List<TripDetailsModel>> _fetchavailableTrips() async {
    List<TripDetailsModel> availableTripsForBooking = [];
    print(widget.selectedDate.toString().split(' ').first);
    print(widget.from);
    print(widget.to);

    QuerySnapshot<Map<String, dynamic>> snapshot = await FirebaseFirestore
        .instance
        .collection('trips')
        .where('tripOrigin', isEqualTo: widget.from)
        .where('tripDestination', isEqualTo: widget.to)
        .where('availibleSeats', isGreaterThan: 0)
        .where(
          'dateOfTravel',
          isEqualTo: widget.selectedDate.toString().split(' ').first,
        )
        .get();

    setState(() {
      availableTripsForBooking = snapshot.docs.map((doc) {
        return TripDetailsModel.fromJson(doc);
      }).toList();
    });
    print(availableTripsForBooking);
    return availableTripsForBooking;
  }

  late Future<List<TripDetailsModel>> tripsAvailable;
  String dateOfTravel = '';

  @override
  void initState() {
    super.initState();
    tripsAvailable = _fetchavailableTrips();
    dateOfTravel = DateFormat('MMM d, E').format(widget.selectedDate!).trim();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8f9fa),
      appBar: AppBar(
        title: Text(
          'Search Results',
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
      body: Column(
        children: [
          TripDetailsCard(widget: widget, dateOfTravel: dateOfTravel),
          Expanded(
            child: FutureBuilder<List<TripDetailsModel>>(
              future: tripsAvailable,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data == null) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Container(
                      margin: EdgeInsetsGeometry.symmetric(vertical: 50),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'No trips found',
                            style: GoogleFonts.plusJakartaSans(
                              textStyle: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF1C3D6E),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'There are no trips going from ${widget.from} to ${widget.to} on $dateOfTravel. Try to refresh or enter a new route or date',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.plusJakartaSans(
                              textStyle: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF1C3D6E),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: () {
                              setState(() {
                                tripsAvailable = _fetchavailableTrips();
                              });
                            },
                            style: FilledButton.styleFrom(
                              minimumSize: const Size(55, 60),
                              backgroundColor: Color(0xFF2D2974),
                              foregroundColor: Color(0xFFE7E8E9),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Text(
                              'Refresh',
                              style: GoogleFonts.plusJakartaSans(
                                textStyle: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final List<TripDetailsModel> availableTrips = snapshot.data!;
                print('available trips $availableTrips');
                return ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: availableTrips.length + 1,
                  itemBuilder: (context, index) {
                    if (availableTrips.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Container(
                          margin: EdgeInsetsGeometry.symmetric(vertical: 50),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'No trips found',
                                style: GoogleFonts.plusJakartaSans(
                                  textStyle: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF1C3D6E),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'There are no trips going from ${widget.from} to ${widget.to} on $dateOfTravel. Try to refresh or enter a new route or date',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.plusJakartaSans(
                                  textStyle: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF1C3D6E),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              FilledButton(
                                onPressed: () {
                                  setState(() {
                                    tripsAvailable = _fetchavailableTrips();
                                  });
                                },
                                style: FilledButton.styleFrom(
                                  minimumSize: const Size(55, 60),
                                  backgroundColor: Color(0xFF2D2974),
                                  foregroundColor: Color(0xFFE7E8E9),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: Text(
                                  'Refresh',
                                  style: GoogleFonts.plusJakartaSans(
                                    textStyle: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    if (index == 0) {
                      return FilterChips(activeFilters: _activeFilters);
                    }
                    print('working');
                    final tripIndex = index - 1;
                    final tripData = availableTrips[tripIndex];
                    print('trip data $tripData');
                    return GestureDetector(
                      onTap: () {
                        tripData.dateOfTravel =
                            dateOfTravel; // to set the date of the trip as part of the trip data
                        print(tripData.tripOrigin);
                        print(tripData.tripDestination);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            settings: const RouteSettings(name: '/selectSeats'),
                            builder: (context) => SelectSeatsScreen(
                              tripData: tripData,
                              numberOfPassengers: _numberOfPassengers,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 24,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  /* 
                              This layout uses 'Expanded' and 'Flexible' to prevent screen overflows. 'Expanded' limits 
                              the left side row so it leaves room for the icons on the right. Inside it, 'Flexible' is 
                              added around the Text widget to dynamically recalculate the available space. Instead of 
                              forcing its way off the screen, 'Flexible' forces the operator name to comfortably wrap 
                              into a second line or display an ellipsis (...) if it runs out of horizontal room.
                              */
                                  Expanded(
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 55,
                                          height: 55,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                            border: Border.all(
                                              color: Color(0xFFCBD5E1),
                                            ),
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                            child: Image.network(
                                              availableTrips[tripIndex].imgUrl,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Flexible(
                                          child: Text(
                                            availableTrips[tripIndex]
                                                .operatorName,
                                            style: GoogleFonts.plusJakartaSans(
                                              textStyle: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: const Color(0xFF1C3D6E),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Wrap(
                                    alignment: WrapAlignment.end,
                                    spacing: 8,
                                    children: availableTrips[tripIndex]
                                        .busAmenities
                                        .map((amenity) {
                                          return Icon(
                                            _getAmenityIcon(amenity),
                                            size: 18,
                                            color: Color(0xFF6B7280),
                                          );
                                        })
                                        .toList(),
                                  ),
                                ],
                              ),
                              SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      RichText(
                                        text: TextSpan(
                                          style: GoogleFonts.plusJakartaSans(
                                            textStyle: TextStyle(
                                              color: Color(0xFF1C3D6E),
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          children: [
                                            TextSpan(
                                              text: availableTrips[tripIndex]
                                                  .tripStartTime
                                                  .substring(
                                                    0,
                                                    6,
                                                  ), //Leave space at the end
                                            ),
                                            TextSpan(
                                              text: availableTrips[tripIndex]
                                                  .tripStartTime
                                                  .substring(6),
                                              style:
                                                  GoogleFonts.plusJakartaSans(
                                                    textStyle: TextStyle(
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        widget.from,
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 30,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            availableTrips[tripIndex]
                                                .tripDuration,
                                            style: GoogleFonts.plusJakartaSans(
                                              textStyle: const TextStyle(
                                                color: Color(0xFF6B7280),
                                                fontSize: 13,
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              const Icon(
                                                Icons
                                                    .radio_button_unchecked_outlined,
                                                color: Color(0xFF6B7280),
                                                size: 8,
                                              ),

                                              //This stretches to fill the space perfectly and draws a clean line
                                              const Expanded(
                                                child: Padding(
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: 4.0,
                                                  ),
                                                  child: Divider(
                                                    thickness: 1.5,
                                                    color: Color(0xFFCBD5E1),
                                                  ),
                                                ),
                                              ),

                                              Container(
                                                height: 8,
                                                width: 8,
                                                decoration: const BoxDecoration(
                                                  color: Color(0xFF6B7280),
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            availableTrips[tripIndex].tripStops,
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.plusJakartaSans(
                                              textStyle: const TextStyle(
                                                color: Color(0xFF6B7280),
                                                fontSize: 13,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      RichText(
                                        text: TextSpan(
                                          style: GoogleFonts.plusJakartaSans(
                                            textStyle: TextStyle(
                                              color: Color(0xFF1C3D6E),
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          children: [
                                            const TextSpan(
                                              text:
                                                  '12:30 ', //Calculated Arival time using trip start time and duration
                                            ),

                                            TextSpan(
                                              text:
                                                  'PM', //From calculated arivaltime
                                              style:
                                                  GoogleFonts.plusJakartaSans(
                                                    fontSize: 13,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        widget.to,
                                        style: GoogleFonts.plusJakartaSans(
                                          textStyle: TextStyle(
                                            color: Color(0xFF1C3D6E),
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 32,
                                ),
                                child: Divider(height: 1),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _getAvailability(
                                    availableTrips[tripIndex].availibleSeats,
                                  ),
                                  Text(
                                    'K ${availableTrips[tripIndex].tripPrice}',
                                    style: GoogleFonts.plusJakartaSans(
                                      textStyle: TextStyle(
                                        color: Color(0xFF1C3D6E),
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class FilterChips extends StatelessWidget {
  const FilterChips({super.key, required List<String> activeFilters})
    : _activeFilters = activeFilters;

  final List<String> _activeFilters;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
      child: SizedBox(
        height: 50,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount:
              _activeFilters.length +
              1, //Plus one because of the extra permanent filter chip
          itemBuilder: (context, index) {
            if (index == 0) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  padding: EdgeInsets.all(13),
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.rectangle,
                    border: Border.all(color: Color(0xFFE9ECEF)),
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                  child: Wrap(
                    spacing: 6,
                    children: [
                      Icon(
                        Icons.tune_outlined,
                        color: Color(0xFF1C3D6E),
                        size: 18,
                      ),
                      Text(
                        'Filters',
                        style: GoogleFonts.plusJakartaSans(
                          textStyle: TextStyle(
                            color: Color(0xFF1C3D6E),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            final filterText =
                _activeFilters[index -
                    1]; //We subtract to read correctly from the list
            return Padding(
              padding: EdgeInsets.only(right: 8),
              child: Container(
                padding: EdgeInsets.all(13),
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.rectangle,
                  border: Border.all(color: Color(0xFFE9ECEF)),
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                child: Text(
                  filterText,
                  style: GoogleFonts.plusJakartaSans(
                    textStyle: TextStyle(
                      color: Color(0xFF1C3D6E),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class TripDetailsCard extends StatelessWidget {
  const TripDetailsCard({
    super.key,
    required this.widget,
    required this.dateOfTravel,
  });

  final SearchResultsScreen widget;
  final String dateOfTravel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(color: Colors.white, shape: BoxShape.rectangle),
      child: ListTile(
        title: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          children: [
            Text(
              widget.from,
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(Icons.arrow_forward, color: Color(0xFF747780), size: 20),
            Text(
              widget.to,
              style: GoogleFonts.plusJakartaSans(
                textStyle: TextStyle(
                  color: Color(0xFF1C3D6E),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.fromLTRB(0, 4, 0, 0),
          child: Wrap(
            spacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Icon(
                Icons.calendar_today_outlined,
                color: Color(0xFF1C3D6E),
                size: 20,
              ),
              Text(
                dateOfTravel,
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Color(0xFFC5C4D1),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Icon(Icons.person_outlined, color: Color(0xFF1C3D6E), size: 20),
              Text(
                '1 Passenger(s)',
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
        ),
        trailing: InkWell(
          onTap: () {},
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xFFEDEEEF),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.edit_outlined,
              color: Color(0xFF1C3D6E),
              size: 18,
            ),
          ),
        ),
      ),
    );
  }
}
