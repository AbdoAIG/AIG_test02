import 'package:hive_flutter/hive_flutter.dart';
import 'package:wasalny/core/constants/app_constants.dart';

class OfflineStorageService {
  static final OfflineStorageService _instance = OfflineStorageService._internal();
  static OfflineStorageService get instance => _instance;
  OfflineStorageService._internal();

  late Box<dynamic> _offlineMapsBox;
  late Box<dynamic> _offlineRoutesBox;
  late Box<dynamic> _favoritesBox;
  late Box<dynamic> _recentSearchesBox;

  Future<void> init() async {
    _offlineMapsBox = await Hive.openBox(AppConstants.offlineMapBox);
    _offlineRoutesBox = await Hive.openBox(AppConstants.offlineRoutesBox);
    _favoritesBox = await Hive.openBox(AppConstants.favoritesBox);
    _recentSearchesBox = await Hive.openBox(AppConstants.recentSearchesBox);
  }

  // Favorites
  Future<void> addToFavorites(String key, Map<String, dynamic> value) async {
    await _favoritesBox.put(key, value);
  }

  Future<void> removeFromFavorites(String key) async {
    await _favoritesBox.delete(key);
  }

  List<Map<String, dynamic>> getFavorites() {
    return _favoritesBox.values
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  bool isFavorite(String key) {
    return _favoritesBox.containsKey(key);
  }

  // Recent Searches
  Future<void> addRecentSearch(String key, Map<String, dynamic> value) async {
    // Keep only last 10 searches
    if (_recentSearchesBox.length >= 10) {
      final firstKey = _recentSearchesBox.keys.first;
      await _recentSearchesBox.delete(firstKey);
    }
    await _recentSearchesBox.put(key, value);
  }

  List<Map<String, dynamic>> getRecentSearches() {
    return _recentSearchesBox.values
        .map((e) => Map<String, dynamic>.from(e))
        .toList()
        .reversed
        .toList();
  }

  Future<void> clearRecentSearches() async {
    await _recentSearchesBox.clear();
  }

  // Offline Routes
  Future<void> cacheRoutes(String city, List<Map<String, dynamic>> routes) async {
    await _offlineRoutesBox.put(city, routes);
  }

  List<Map<String, dynamic>>? getCachedRoutes(String city) {
    final data = _offlineRoutesBox.get(city);
    if (data == null) return null;
    return (data as List).map((e) => Map<String, dynamic>.from(e)).toList();
  }

  // Offline Maps
  Future<void> cacheMapData(String region, Map<String, dynamic> data) async {
    await _offlineMapsBox.put(region, data);
  }

  Map<String, dynamic>? getCachedMapData(String region) {
    final data = _offlineMapsBox.get(region);
    if (data == null) return null;
    return Map<String, dynamic>.from(data);
  }

  // Clear all
  Future<void> clearAll() async {
    await _offlineMapsBox.clear();
    await _offlineRoutesBox.clear();
    await _favoritesBox.clear();
    await _recentSearchesBox.clear();
  }
}
