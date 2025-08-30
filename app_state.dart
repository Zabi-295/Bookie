import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/hotel.dart';
import '../data/hotels.dart';

class AppState extends ChangeNotifier {
  final List<Hotel> _allHotels = demoHotels;
  final Set<int> _favoriteIds;
  String _searchCity = '';
  double _maxPrice = 9999;
  double _minRating = 0;

  AppState._(this._favoriteIds);

  static Future<AppState> init() async {
    final prefs = await SharedPreferences.getInstance();
    final favs = prefs.getStringList('favorites')?.map(int.parse).toSet() ?? {};
    return AppState._(favs);
  }

  List<Hotel> get hotels => _allHotels
      .where(
        (h) => _searchCity.isEmpty
            ? true
            : h.city.toLowerCase().contains(_searchCity.toLowerCase()),
      )
      .where((h) => h.pricePerNight <= _maxPrice)
      .where((h) => h.rating >= _minRating)
      .toList();

  List<Hotel> get favorites =>
      _allHotels.where((h) => _favoriteIds.contains(h.id)).toList();

  void setSearchCity(String city) {
    _searchCity = city;
    notifyListeners();
  }

  void setFilters({double? maxPrice, double? minRating}) {
    if (maxPrice != null) _maxPrice = maxPrice;
    if (minRating != null) _minRating = minRating;
    notifyListeners();
  }

  bool isFavorite(int id) => _favoriteIds.contains(id);

  Future<void> toggleFavorite(int id) async {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'favorites',
      _favoriteIds.map((e) => e.toString()).toList(),
    );
    notifyListeners();
  }
}
