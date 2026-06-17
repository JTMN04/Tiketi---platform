//This file is isolated because whenever data loads from the storage of the phone, it triggers setstate, and so the screen blinks because the screen was already built, set state rebuilds when data loads.
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tiketi_plan_book_track/models/history_model.dart';
import 'package:intl/intl.dart';
import 'package:tiketi_plan_book_track/screens/navigation/home/booking/search_results_screen.dart';
import 'package:tiketi_plan_book_track/services/storage_service.dart';

class IsolatedRecentSearchHistoryChips extends StatefulWidget {
  final void Function({
    required String from,
    required String to,
    required String newDate,
  })
  saveSearch;
  const IsolatedRecentSearchHistoryChips({super.key, required this.saveSearch});

  @override
  State<IsolatedRecentSearchHistoryChips> createState() =>
      _IsolatedRecentSearchHistoryChipsState();
}

class _IsolatedRecentSearchHistoryChipsState
    extends State<IsolatedRecentSearchHistoryChips> {
  List<HistoryChip> historyChips = [];
  bool isLoading = true;
  //Load search history from device
  Future<void> refreshHistory() async {
    List<HistoryChip> savedSearch = await StorageService.getRecentSearches();
    if (mounted) {
      setState(() {
        historyChips = savedSearch;
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    refreshHistory();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return SizedBox(height: 45, child: CircularProgressIndicator());
    }
    if (historyChips.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Recent Searches',
            style: GoogleFonts.inter(
              textStyle: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF191c1d),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 45,
          child: RecentSearchesHistoryChips(
            loadInitialHistory: refreshHistory,
            historyChips: historyChips,
            saveSearch:
                (({
                  required String from,
                  required String to,
                  required String newDate,
                }) async {
                  widget.saveSearch(from: from, to: to, newDate: newDate);
                  await refreshHistory();
                }),
          ), //Will depend on wheather there is recent searches or not
        ),
      ],
    );
  }
}

class RecentSearchesHistoryChips extends StatefulWidget {
  const RecentSearchesHistoryChips({
    super.key,
    required this.loadInitialHistory,
    required this.saveSearch,
    required this.historyChips,
  });

  final VoidCallback loadInitialHistory;
  final Function({
    required String from,
    required String to,
    required String newDate,
  })
  saveSearch;
  final List<HistoryChip> historyChips;

  @override
  State<RecentSearchesHistoryChips> createState() =>
      _RecentSearchesHistoryChipsState();
}

class _RecentSearchesHistoryChipsState
    extends State<RecentSearchesHistoryChips> {
  bool isPressed = false;

  DateTime? selectedDate;
  Future<void> _selectDate({required String from, required String to}) async {
    DateTime? newSearchDate;
    String storeSearchDate = '';
    final DateTime dateNow = DateTime.now();
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: dateNow,
      firstDate: DateTime(dateNow.year),
      lastDate: DateTime(
        dateNow.year + 1,
      ), // We add one year to make it possible to book within a year from the current one
    );

    setState(() {
      if (!(pickedDate == null)) {
        selectedDate = pickedDate;
        storeSearchDate = selectedDate != null
            ? DateFormat('MMM d, yyyy').format(selectedDate!)
            : '';
        newSearchDate = selectedDate!;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SearchResultsScreen(
              from: from,
              to: to,
              selectedDate: newSearchDate,
            ),
          ),
        );
        widget.saveSearch(from: from, to: to, newDate: storeSearchDate);
        isPressed = true;
      } else {
        isPressed = false;
      }
    });
  }

  int selectedChipIndex = -1;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: widget.historyChips.length,
      itemBuilder: (context, index) {
        final isSelected = selectedChipIndex == index;
        return Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: GestureDetector(
            onTap: () {
              _selectDate(
                from: widget.historyChips[index].from,
                to: widget.historyChips[index].to,
              );
              setState(() {
                selectedChipIndex = index;
              });
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected && isPressed
                    ? const Color(0xFF2D2974)
                    : const Color(0xFFf3f4f5),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isSelected && isPressed
                      ? const Color(0xFF2D2974)
                      : const Color(0xFFE9ECEF),
                ),
              ),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(
                      Icons.schedule_outlined,
                      color: isSelected && isPressed
                          ? Colors.white
                          : Color(0xFF43474F),
                      size: 20,
                    ),
                    SizedBox(width: 8),
                    Text(
                      '${widget.historyChips[index].from} → ${widget.historyChips[index].to}',
                      style: GoogleFonts.plusJakartaSans(
                        textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isSelected && isPressed
                              ? Colors.white
                              : Color(0xFF43474F),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
