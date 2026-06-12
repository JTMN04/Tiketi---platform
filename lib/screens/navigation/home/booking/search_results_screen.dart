import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/models/user_model.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/booking/select_seats_screen.dart';
import 'package:tiketi_plan_book_track/models/bus_type_model.dart';

//To support the mock up database
import 'dart:math';
import 'package:tiketi_plan_book_track/models/trip_details_model.dart';

//To Mock database data
// Helper to easily randomize combinations of amenities
List<String> _getRandomAmenities() {
  final allAmenities = [
    'wifi',
    'power',
    'ac_unit',
    'snacks',
  ]; // Toilets can also be added as an amenity, but I left it out for now because not all buses have them and I wanted to have a good mix of amenities in the mock data.
  final random = Random();

  // Shuffles and takes a random amount of items (at least 1, up to all 3)
  final count = random.nextInt(allAmenities.length) + 1;
  final shuffled = List<String>.from(allAmenities)..shuffle(random);
  return shuffled.take(count).toList();
}

// Your dataset containing TripDetailsModel instances
final List<TripDetailsModel> zambianTripsMockData = [
  // 1. Power Tools Logistics (Standard 3x2 Layout)
  TripDetailsModel(
    id: 'PT-LUS-KTW-01',
    operatorName: 'Power Tools Logistics',
    imgUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDfvKR9i4T4JlPBGxC3N8I4fbje3xJeqp9cH9MJ7YYfxBYVg1Q0sVk6o0Xt1G9OA2239V_5iIGy8NzSdw07drYseucnY78TxPERuJNbgQRWPHDbFPEKKWKjBWxhsqQeUl3RT2OkivU5MZjlHSJ7-DrPx9H_2ronAPXKh9citXZLXpqmA_KRGx1OrIkkgUkNcWjhzqIvx6vhTnIrX3a96rjrzhx8BeDn5FPOACQd3bXy_PwbV_-Nx91d0hlQ_hs8ThTfBlJG7XbCVW0u',
    busAmenities: _getRandomAmenities(),
    tripStartTime: '05:00 AM',
    tripOrigin: 'Lusaka',
    tripDestination: 'Kitwe',
    tripDuration: '5h 30m',
    tripStops: 'Kabwe, Lusaka',
    dateOfTravel: '',
    availibleSeats: 32,
    tripPrice: 320.00,
    route: 'Lusaka to Kitwe via T2 & T3',
    busLayout: BusLayout(
      busName: 'Scania',
      totalSeats: 65,
      rows: 13,
      columns: 5,
      aisleIndices: [2],
    ),
    bio:
        'The pulse of the Copperbelt. PowerTools provides high-frequency, dependable departures connecting Kitwe, Ndola, Lusaka, and Solwezi.',
    phoneNumber: '+260 966 445566',
    email: 'info@powertools.zm',
    website: null,
  ),

  // 2. Euro Africa Bus Services (Luxury 2x2 Layout)
  TripDetailsModel(
    id: 'EA-KTW-LVS-02',
    operatorName: 'Euro Africa Bus Services',
    imgUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDWBhFU1m7MewEyw5hdhYnpvuiHXIQB6Xf5XQtb0GfTtiHB1lRPhUXUcMWSGTpE4bPsW9_zPrnsXhBxTgGX8FX1O5ZAcW77SLQf410lfqlWCBO_nxfhGoqO0uH1eZGDAVrCZpi6x5LHjlK1BtHDOFT3ec3ltS_R6uO1SJjXgEKhDhNMtUv7y0esj65-fGkh2jgRv1LFcWS7QyD_r5MT7uY_9_pX-lCvm_66WRMoBkau4Z-re8LR0JATWSShZLlZl7xW8_Y_waqp_9jg',
    busAmenities: _getRandomAmenities(),
    tripStartTime: '08:30 AM',
    tripOrigin: 'Kitwe',
    tripDestination: 'Livingstone',
    tripDuration: '11h 45m',
    tripStops: 'Ndola',
    dateOfTravel: '',
    availibleSeats: 3,
    tripPrice: 550.00,
    route: 'Copperbelt to Southern Province Express',
    busLayout: BusLayout(
      busName: 'Scania',
      totalSeats: 65,
      rows: 13,
      columns: 5,
      aisleIndices: [2],
    ),
    bio:
        'The historic and revitalized national pride of Zambian public transport, connecting major provincial capitals with reliable schedules.',
    phoneNumber: '+260 211 223344',
    email: 'info@ubz.co.zm',
    website: 'https://ubz.co.zm',
  ),

  // 3. Mazhandu Family Bus (Spacious 2x3 Layout)
  TripDetailsModel(
    id: 'MFB-LUS-CHPT-03',
    operatorName: 'Mazhandu Family Bus',
    imgUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDWBhFU1m7MewEyw5hdhYnpvuiHXIQB6Xf5XQtb0GfTtiHB1lRPhUXUcMWSGTpE4bPsW9_zPrnsXhBxTgGX8FX1O5ZAcW77SLQf410lfqlWCBO_nxfhGoqO0uH1eZGDAVrCZpi6x5LHjlK1BtHDOFT3ec3ltS_R6uO1SJjXgEKhDhNMtUv7y0esj65-fGkh2jgRv1LFcWS7QyD_r5MT7uY_9_pX-lCvm_66WRMoBkau4Z-re8LR0JATWSShZLlZl7xW8_Y_waqp_9jg',
    busAmenities: _getRandomAmenities(),
    tripStartTime: '06:15 AM',
    tripOrigin: 'Lusaka',
    tripDestination: 'Chipata',
    tripDuration: '7h 15m',
    tripStops: 'Direct',
    dateOfTravel: '',
    availibleSeats: 10,
    tripPrice: 380.00,
    route: 'Great East Road Transit',
    busLayout: BusLayout(
      busName: 'Scania',
      totalSeats: 65,
      rows: 13,
      columns: 5,
      aisleIndices: [2],
    ),
    bio:
        'A household name in Zambian transit, renowned for safe, daily passenger liner services along the southern route from Lusaka to Livingstone.',
    phoneNumber: '+260 977 770011',
    email: 'bookings@mazhandu.com',
    website: null,
  ),

  // 4. Shalom Bus Services (Standard 3x2 Layout)
  TripDetailsModel(
    id: 'SBS-LUS-NDL-04',
    operatorName: 'Shalom Bus Services',
    imgUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDfvKR9i4T4JlPBGxC3N8I4fbje3xJeqp9cH9MJ7YYfxBYVg1Q0sVk6o0Xt1G9OA2239V_5iIGy8NzSdw07drYseucnY78TxPERuJNbgQRWPHDbFPEKKWKjBWxhsqQeUl3RT2OkivU5MZjlHSJ7-DrPx9H_2ronAPXKh9citXZLXpqmA_KRGx1OrIkkgUkNcWjhzqIvx6vhTnIrX3a96rjrzhx8BeDn5FPOACQd3bXy_PwbV_-Nx91d0hlQ_hs8ThTfBlJG7XbCVW0u',
    busAmenities: _getRandomAmenities(),
    tripStartTime: '10:30 AM',
    tripOrigin: 'Lusaka',
    tripDestination: 'Ndola',
    tripDuration: '4h 45m',
    tripStops: 'Kabwe, Kapiri Mposhi',
    dateOfTravel: '',
    availibleSeats: 22,
    tripPrice: 300.00,
    route: 'Lusaka to Copperbelt Midday Transit',
    busLayout: BusLayout(
      busName: 'Scania',
      totalSeats: 65,
      rows: 13,
      columns: 5,
      aisleIndices: [2],
    ),
    bio:
        'Safe and comfortable transit options specializing in routes heading West toward Mongu and South toward the tourist capital, Livingstone.',
    phoneNumber: '+260 955 889900',
    email: 'contact@shalombus.zm',
    website: null,
  ),

  // 5. Likili Bus Transport (High Capacity 3x2 Layout)
  TripDetailsModel(
    id: 'LBT-LUS-MNS-05',
    operatorName: 'Likili Bus Transport',
    imgUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDpVVywdhExX5DYOGZNQx54VamD_kp04KeDAUYi20FOTHiMjPCqnIUYd936n-w2yCbhukIvM26kgvqh_VwJMgI2TgLnk_d9_OdFc2YsR6FMua7eLMESZlAmtsT20YCKLr4IcBWSYgV9226zNoyEA3IdGVV1GWCY6prLTZ--FByF70R2tLEN4Svwc61gmM1OLcIX56ZxqRyaNYwXlwi_zQD_vHmTNTDVkc8JAdKSnoITRpTCVsPObsDCJ82PaFBaVmp2oVLTkD-itJJn',
    busAmenities: _getRandomAmenities(),
    tripStartTime: '04:00 AM',
    tripOrigin: 'Lusaka',
    tripDestination: 'Mansa',
    tripDuration: '10h 30m',
    tripStops: 'Kabwe',
    dateOfTravel: '',
    availibleSeats: 41,
    tripPrice: 420.00,
    route: 'Luapula Province Highway Express',
    busLayout: BusLayout(
      busName: 'Scania',
      totalSeats: 65,
      rows: 13,
      columns: 5,
      aisleIndices: [2],
    ),
    bio:
        'A vital passenger transport link servicing Northern routes out of the Copperbelt and Lusaka with direct connections to Nakonde and Mansa.',
    phoneNumber: '+260 977 454545',
    email: null,
    website: null,
  ),

  // 6. Wada Chovu Transport (Standard 2x3 Layout)
  TripDetailsModel(
    id: 'WCT-SOL-LUS-06',
    operatorName: 'Wada Chovu Transport',
    imgUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDfvKR9i4T4JlPBGxC3N8I4fbje3xJeqp9cH9MJ7YYfxBYVg1Q0sVk6o0Xt1G9OA2239V_5iIGy8NzSdw07drYseucnY78TxPERuJNbgQRWPHDbFPEKKWKjBWxhsqQeUl3RT2OkivU5MZjlHSJ7-DrPx9H_2ronAPXKh9citXZLXpqmA_KRGx1OrIkkgUkNcWjhzqIvx6vhTnIrX3a96rjrzhx8BeDn5FPOACQd3bXy_PwbV_-Nx91d0hlQ_hs8ThTfBlJG7XbCVW0u',
    busAmenities: _getRandomAmenities(),
    tripStartTime: '06:00 AM',
    tripOrigin:
        'Solwezi', //will be a result depending on the search from the user
    tripDestination: 'Lusaka',
    tripDuration: '9h 15m',
    tripStops: 'Ndola',
    dateOfTravel: '',
    availibleSeats: 19,
    tripPrice: 400.00,
    route: 'North-Western Province to Lusaka Trunk Route',
    busLayout: BusLayout(
      busName: 'Scania',
      totalSeats: 65,
      rows: 13,
      columns: 5,
      aisleIndices: [2],
    ),
    bio:
        'Premium intercity and cross-border transport operator specializing in long-distance luxury travel connecting the Copperbelt to South Africa.',
    phoneNumber: '+260 212 225566',
    email: 'support@juldanmotors.zm',
    website: 'https://www.juldanmotors.zm',
  ),
];
//Mock up data ends here

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({
    super.key,
    required this.from,
    required this.to,
    required this.dateOfTravel,
  });

  final String from;
  final String to;
  final String dateOfTravel;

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
            Navigator.pop(context);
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
          TripDetailsCard(widget: widget, dateOfTravel: widget.dateOfTravel),
          Expanded(
            child: ListView.builder(
              itemCount: zambianTripsMockData.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return FilterChips(activeFilters: _activeFilters);
                }

                final tripIndex = index - 1;
                final tripData = zambianTripsMockData[tripIndex];
                return GestureDetector(
                  onTap: () {
                    tripData.dateOfTravel = widget
                        .dateOfTravel; // to set the date of the trip as part of the trip data
                    print(tripData.tripOrigin);
                    print(tripData.tripDestination);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SelectSeatsScreen(
                          tripData: tripData,
                          numberOfPassengers: _numberOfPassengers,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 55,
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
                                          zambianTripsMockData[tripIndex]
                                              .imgUrl,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text(
                                        zambianTripsMockData[tripIndex]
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
                                children: zambianTripsMockData[tripIndex]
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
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
                                          text: zambianTripsMockData[tripIndex]
                                              .tripStartTime
                                              .substring(
                                                0,
                                                6,
                                              ), //Leave space at the end
                                        ),
                                        TextSpan(
                                          text: zambianTripsMockData[tripIndex]
                                              .tripStartTime
                                              .substring(6),
                                          style: GoogleFonts.plusJakartaSans(
                                            textStyle: TextStyle(fontSize: 13),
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
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        zambianTripsMockData[tripIndex]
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
                                        zambianTripsMockData[tripIndex]
                                            .tripStops,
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
                                          style: GoogleFonts.plusJakartaSans(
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
                            padding: const EdgeInsets.symmetric(vertical: 32),
                            child: Divider(height: 1),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _getAvailability(
                                zambianTripsMockData[tripIndex].availibleSeats,
                              ),
                              Text(
                                'K ${zambianTripsMockData[tripIndex].tripPrice}',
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
