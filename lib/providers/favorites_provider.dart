import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesProvider extends ChangeNotifier {
  Set<String> _favorites = {};

  Set<String> get favorites => _favorites;

  FavoritesProvider() {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesList = prefs.getStringList('favorites') ?? [];
    _favorites = Set.from(favoritesList);
    notifyListeners();
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', _favorites.toList());
  }

  bool isFavorite(String coinId) {
    return _favorites.contains(coinId);
  }

  Future<void> toggleFavorite(String coinId) async {
    if (_favorites.contains(coinId)) {
      _favorites.remove(coinId);
    } else {
      _favorites.add(coinId);
    }
    await _saveFavorites();
    notifyListeners();
  }
}

