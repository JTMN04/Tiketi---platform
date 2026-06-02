import 'package:shared_preferences/shared_preferences.dart';
import 'package:tiketi_plan_book_track/models/history_model.dart';
import 'dart:convert'; //Converting map to string and strigs into map using jsonDecode and jsonEncode

class StorageService {
  static const String _recentSerchesKey = 'recent_searhes';

  //Read from storage
  static Future<List<HistoryChip>> getRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> inStorageJsonList = prefs.getStringList(_recentSerchesKey) ?? [];

    return inStorageJsonList.map((stringItemInJson) {
      final Map<String, dynamic> jsonMap = jsonDecode(stringItemInJson);
      return HistoryChip.fromJson(jsonMap);
    }).toList();
  }

  //Write to storage
  static Future<void> saveSearch(HistoryChip newSearch) async {
    final prefs = await SharedPreferences.getInstance();
    List<HistoryChip> currentSearchHistory = await getRecentSearches();

    //To avoid duplicates
    currentSearchHistory.removeWhere((search) =>
      search.from == newSearch.from &&
      search.to == newSearch.to
    );

    currentSearchHistory.insert(0, newSearch); //Making sure the new search is at the begining of the list
    if(currentSearchHistory.length > 5) {
      currentSearchHistory = currentSearchHistory.sublist(0, 5); // To cap the list to 5 to match the storage budget
    }

    List<String> inStorageJsonList = currentSearchHistory.map((searchObject) {
      return jsonEncode(searchObject.toJson());
    }).toList();

    await prefs.setStringList(_recentSerchesKey, inStorageJsonList);
  }
}