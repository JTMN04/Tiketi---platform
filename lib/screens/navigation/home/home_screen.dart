import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/models/history_model.dart';
import 'package:tiketi_plan_book_track/models/operator_model.dart';
import 'package:tiketi_plan_book_track/models/user_model.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/booking/search_results_screen.dart';
import 'package:intl/intl.dart';
import 'package:tiketi_plan_book_track/services/storage_service.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/bus_operator_screen.dart';
import 'package:tiketi_plan_book_track/components/isolated_recent_search_history.dart';
import 'package:tiketi_plan_book_track/components/isolated_popular_operators.dart';
import 'package:tiketi_plan_book_track/data/trip_details_mockup_data.dart';

const List<String> zambianLocations = [
  // --- Central Province ---
  'Chibombo',
  'Chisamba',
  'Chitambo',
  'Itezhi-Tezhi',
  'Kabwe',
  'Kapiri Mposhi',
  'Luano',
  'Mkushi',
  'Mumbwa',
  'Ngabwe',
  'Serenje',
  'Shibuyunji',

  // --- Copperbelt Province ---
  'Chililabombwe',
  'Chingola',
  'Kalulushi',
  'Kitwe',
  'Luanshya',
  'Lufwanyama',
  'Masaiti',
  'Mpongwe',
  'Mufulira',
  'Ndola',

  // --- Eastern Province ---
  'Chadiza',
  'Chama',
  'Chasefu',
  'Chipangali',
  'Chipata',
  'Kasenengwa',
  'Katete',
  'Lumezi',
  'Lundazi',
  'Lusangazi',
  'Mambwe',
  'Nyimba',
  'Petauke',
  'Sinda',
  'Vubwi',

  // --- Luapula Province ---
  'Chembe',
  'Chifunabuli',
  'Chipili',
  'Kawambwa',
  'Lunga',
  'Mansa',
  'Milenge',
  'Mwansabombwe',
  'Mwense',
  'Nchelenge',
  'Samfya',

  // --- Lusaka Province ---
  'Chilanga',
  'Chongwe',
  'Kafue',
  'Luangwa',
  'Lusaka',
  'Rufunsa',

  // --- Muchinga Province ---
  'Chinsali',
  'Isoka',
  'Kanchibiya',
  'Lavushimanda',
  'Mafinga',
  'Mpika',
  'Nakonde',
  'Shiwang\'andu',

  // --- Northern Province ---
  'Chilubi',
  'Kaputa',
  'Kasama',
  'Luwingu',
  'Mbala',
  'Mporokoso',
  'Mpulungu',
  'Mungwi',
  'Nsama',
  'Senga Hill',

  // --- North-Western Province ---
  'Chavuma',
  'Ikelenge',
  'Kabompo',
  'Kalumbila',
  'Kasempa',
  'Manyinga',
  'Mufumbwe',
  'Mushindamo',
  'Mwinilunga',
  'Solwezi',
  'Zambezi',

  // --- Southern Province ---
  'Chikankata',
  'Choma',
  'Gwembe',
  'Kalomo',
  'Kazungula',
  'Livingstone',
  'Mazabuka',
  'Monze',
  'Namwala',
  'Pemba',
  'Siavonga',
  'Sinazongwe',
  'Zimba',

  // --- Western Province ---
  'Kalabo',
  'Kaoma',
  'Limulunga',
  'Luampa',
  'Lukulu',
  'Mitete',
  'Mongu',
  'Mulobezi',
  'Mwandi',
  'Nkeyema',
  'Nalolo',
  'Senanga',
  'Sesheke',
  'Shang\'ombo',
  'Sikongo',
  'Sioma',

  // --- Key Commercial border posts & Transit Areas ---
  'Chirundu',
  'Chanida',
  'Mwenda',
  'Kashiba',
  'Mokambo',
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, title});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //To mimic data from the database
  final _user = UserModel(
    fullName: 'Justin Towa',
    uid: '',
    email: 'tiketiUser@gmail.com',
    phoneNumber: '+260 970212345',
    profileUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCo3jfz6NR9IY0vr55lWcv3Ap3CuXin5gRp9A-a7nXmMRPv-QzAh8AQHhEXL5n_bc4PLindkykwTGGFgMepjLdHrBqjz8IbAh8RGTN0CeYaNe9TrYX87JoF5tAC15XSF2zkKloE7VpyBcX0fwDBoBOFN_VM6yB8Wkbo0d6_snnUuZn_MN8jH5YEPEp5thR32b9hvCSYoCYy3AAXx8PyYhgE4x2QsbOuUSFibDatJ-fgQsyfp3SUkiH_od8RWgjmI71lPvNSsONAR-OM',
  );

  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  //Save search history to device
  Future<void> _saveSearch({
    required String from,
    required String to,
    required String newDate,
  }) async {
    HistoryChip newSearch = HistoryChip(from: from, to: to, date: newDate);

    await StorageService.saveSearch(newSearch);
  }

  late Future<QuerySnapshot<Map<String, dynamic>>> popularOperators;

  @override
  void initState() {
    super.initState();
    popularOperators = FirebaseFirestore.instance
        .collection('busOperators')
        .orderBy('reviews', descending: true)
        .limit(3)
        .get();
  }

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    _dateController.dispose();
    super.dispose();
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
        leading: const Icon(Icons.menu_outlined, color: Color(0xFF1C3D6E)),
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Text(
                'Where are you going?',
                style: GoogleFonts.inter(
                  textStyle: TextStyle(
                    color: Color(0xFF191c1d),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SearchCard(
                fromController: _fromController,
                toController: _toController,
                dateController: _dateController,
                saveSearch: _saveSearch,
              ),
              IsolatedRecentSearchHistoryChips(saveSearch: _saveSearch),
              const SizedBox(height: 24),
              IsolatedPopularOperators(popularOperators: popularOperators),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchCard extends StatefulWidget {
  const SearchCard({
    super.key,
    required this.fromController,
    required this.toController,
    required this.dateController,
    required this.saveSearch,
  });

  final TextEditingController fromController;
  final TextEditingController toController;
  final TextEditingController dateController;
  final void Function({
    required String from,
    required String to,
    required String newDate,
  })
  saveSearch;

  @override
  State<SearchCard> createState() => _SearchCardState();
}

class _SearchCardState extends State<SearchCard> {
  DateTime? selectedDate;
  Future<void> _selectDate() async {
    final DateTime dateNow = DateTime.now();
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: dateNow,
      firstDate: DateTime(dateNow.year),
      lastDate: DateTime(dateNow.year + 1),
    );

    setState(() {
      selectedDate = pickedDate;
      widget.dateController.text = selectedDate != null
          ? DateFormat('MMM d, yyyy').format(selectedDate!)
          : '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (textEditingValue.text == '') {
                return const Iterable<String>.empty();
              }

              return zambianLocations.where((String town) {
                return town.toLowerCase().contains(
                  textEditingValue.text.toLowerCase(),
                );
              });
            },
            onSelected: (String selection) {
              widget.fromController.text = selection;
            },
            fieldViewBuilder:
                (context, textController, focusNode, onFieldSubmitted) {
                  textController.text = widget.fromController.text;
                  textController.addListener(
                    () => widget.fromController.text = textController.text,
                  );

                  return TextField(
                    controller: textController,
                    focusNode: focusNode,
                    obscureText: false,
                    decoration: const InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFf3f4f5),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFFf3f4f5)),
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        borderSide: BorderSide(
                          color: Color(0xFF2D2974),
                          width: 2,
                        ),
                      ),
                      prefixIcon: Icon(Icons.radio_button_unchecked),
                      labelText: 'From',
                    ),
                  );
                },
          ),
          SizedBox(height: 12),
          Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (textEditingValue.text == '') {
                return const Iterable<String>.empty();
              }

              return zambianLocations.where((String town) {
                return town.toLowerCase().contains(
                  textEditingValue.text.toLowerCase(),
                );
              });
            },
            onSelected: (String selection) {
              widget.toController.text = selection;
            },
            fieldViewBuilder:
                (context, textController, focusNode, onFieldSubmitted) {
                  textController.text = widget.toController.text;
                  textController.addListener(
                    () => widget.toController.text = textController.text,
                  );

                  return TextField(
                    controller: textController,
                    focusNode: focusNode,
                    obscureText: false,
                    decoration: const InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFf3f4f5),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFFf3f4f5)),
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        borderSide: BorderSide(
                          color: Color(0xFF2D2974),
                          width: 2,
                        ),
                      ),
                      prefixIcon: Icon(Icons.location_on_outlined),
                      labelText: 'To',
                    ),
                  );
                },
          ),
          SizedBox(height: 12),
          TextField(
            controller: widget.dateController,
            keyboardType: TextInputType.datetime,
            obscureText: false,
            decoration: const InputDecoration(
              filled: true,
              fillColor: Color(0xFFf3f4f5),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFf3f4f5)),
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                borderSide: BorderSide(color: Color(0xFF2D2974), width: 2),
              ),
              prefixIcon: Icon(Icons.calendar_today_outlined),
              labelText: 'mmm/d/yyyy', // Should get current year
            ),
            onTap: () {
              _selectDate();
            },
          ),
          SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton(
              onPressed: () {
                FocusManager.instance.primaryFocus?.unfocus();
                if (widget.fromController.text.trim().isEmpty ||
                    widget.toController.text.trim().isEmpty ||
                    widget.dateController.text.trim().isEmpty) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: const Color(0xFFFEEBEE),
                        behavior: SnackBarBehavior.floating,
                        content: Text(
                          'Please fill in all fields (From, To, and Date).',
                          style: GoogleFonts.plusJakartaSans(
                            textStyle: TextStyle(
                              color: Color(0xFFBC0101),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                } else if (widget.fromController.text ==
                    widget.toController.text) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: const Color(0xFFFEEBEE),
                        behavior: SnackBarBehavior.floating,
                        content: Text(
                          'Starting point and destination locations cannot be the same.',
                          style: GoogleFonts.plusJakartaSans(
                            textStyle: TextStyle(
                              color: Color(0xFFBC0101),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                } else {
                  widget.saveSearch(
                    from: widget.fromController.text,
                    to: widget.toController.text,
                    newDate: widget.dateController.text,
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SearchResultsScreen(
                        from: widget.fromController.text.trim(),
                        to: widget.toController.text.trim(),
                        selectedDate:
                            selectedDate!, //For saftey, send the year too and keep in the background. The database should be able to handle the year and ignore it when comparing dates for search results. This is just to make sure that if the user selects a date in the next year, we can still show them results for that date without any issues.
                      ),
                    ),
                  );
                }
              },
              style: FilledButton.styleFrom(
                backgroundColor: Color(0xFF2D2974),
                foregroundColor: Color(0xFFE7E8E9),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                'Find Buses',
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
  }
}
