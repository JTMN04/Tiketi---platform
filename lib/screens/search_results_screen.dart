import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/models/user_model.dart';

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key, required this.from, required this.to, required this.dateOfTravel});

  final String from;
  final String to;
  final String dateOfTravel;

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  //To mimic data from the database
  final _user = UserModel(fullName: 'Justin Towa', uid: '', email: 'tiketiUser@gmail.com', profileUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCo3jfz6NR9IY0vr55lWcv3Ap3CuXin5gRp9A-a7nXmMRPv-QzAh8AQHhEXL5n_bc4PLindkykwTGGFgMepjLdHrBqjz8IbAh8RGTN0CeYaNe9TrYX87JoF5tAC15XSF2zkKloE7VpyBcX0fwDBoBOFN_VM6yB8Wkbo0d6_snnUuZn_MN8jH5YEPEp5thR32b9hvCSYoCYy3AAXx8PyYhgE4x2QsbOuUSFibDatJ-fgQsyfp3SUkiH_od8RWgjmI71lPvNSsONAR-OM');
  // final List<String> _allAvailableFilters = ['Cheapest','Most Expensive', 'Early Morning',
  //                               'Morning', 'Afternoon', 'Night', 'Outlets', 'Wi-Fi',
  //                               'Tv', 'Snacks', 'Any', 'Few seats left', 'Plenty seats'];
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
      body: Column(
        children: [
          TripDetailsCard(widget: widget),
          SizedBox(height: 16,),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _activeFilters.length + 1, //Plus one because of the extra permanent filter chip
              itemBuilder: (context, index) {
                if(index == 0) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Container(
                      padding: EdgeInsets.all(13),
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.rectangle,
                        border: Border.all(
                          color: Color(0xFFE9ECEF)
                        ),
                        borderRadius: BorderRadius.all(
                          Radius.circular(12)
                        )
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
                                fontWeight: FontWeight.w600
                              )
                            ),
                          )
                        ],
                      ),
                    )
                  );
                }

                final filterText = _activeFilters[index - 1]; //We subtract to read correctly from the list
                return Padding(
                  padding: EdgeInsets.only(right: 8),
                  child: Container(
                    padding: EdgeInsets.all(13),
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.rectangle,
                      border: Border.all(
                        color: Color(0xFFE9ECEF)
                      ),
                      borderRadius: BorderRadius.all(
                        Radius.circular(12)
                      )
                    ), 
                    child: Text(
                      filterText,
                      style: GoogleFonts.plusJakartaSans(
                        textStyle: TextStyle(
                          color: Color(0xFF1C3D6E),
                          fontSize: 13,
                          fontWeight: FontWeight.w600
                        )
                      ),
                    ),                     
                  ),
                );
              },
            ),
          )
        ],
      )
    );
  }
}

class TripDetailsCard extends StatelessWidget {
  const TripDetailsCard({
    super.key,
    required this.widget,
  });

  final SearchResultsScreen widget;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.rectangle
      ),
      child: ListTile(
        title: Padding(
          padding: const EdgeInsets.fromLTRB(0, 0, 0, 4),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            children: [
              Text(
                widget.from,
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 18,
                    fontWeight: FontWeight.w600
                  )
                ),
              ),
              Icon(
                Icons.arrow_forward,
                color: Color(0xFF747780),
                size: 20,
              ),
              Text(
                widget.to,
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 18,
                    fontWeight: FontWeight.w600
                  )
                ),
              ),
            ],
          ),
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
                'Oct 24, Tue',
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color:Color(0xFF1C3D6E),
                    fontSize: 14,
                    fontWeight: FontWeight.w500 
                  )
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Color(0xFFC5C4D1),
                    shape: BoxShape.circle
                  ),
                ),
              ),
              Icon(
                Icons.person_outlined,
                color: Color(0xFF1C3D6E),
                size: 20,
              ),
              Text(
                '1 Passenger(s)',
                style: GoogleFonts.plusJakartaSans(
                  textStyle: TextStyle(
                    color: Color(0xFF1C3D6E),
                    fontSize: 16,
                    fontWeight: FontWeight.w500
                  )
                ),
              )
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
              shape: BoxShape.circle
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