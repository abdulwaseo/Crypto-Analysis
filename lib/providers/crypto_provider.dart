import 'package:flutter/material.dart';
import '../models/coin.dart';
import '../services/api_service.dart';

class CryptoProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Coin> _coins = [];
  List<Coin> _filteredCoins = [];
  String _selectedCurrency = 'usd';
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';

  List<Coin> get coins => _filteredCoins;
  String get selectedCurrency => _selectedCurrency;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;

  final List<String> currencies = ['usd', 'eur', 'gbp', 'jpy', 'cad', 'aud'];

  Future<void> fetchCoins() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _coins = await _apiService.getCoins(vsCurrency: _selectedCurrency);
      _filterCoins();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Coin?> getCoinDetails(String id) async {
    try {
      return await _apiService.getCoinDetails(id, vsCurrency: _selectedCurrency);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  void changeCurrency(String currency) {
    _selectedCurrency = currency;
    fetchCoins();
  }

  void searchCoins(String query) {
    _searchQuery = query;
    _filterCoins();
  }

  void _filterCoins() {
    if (_searchQuery.isEmpty) {
      _filteredCoins = List.from(_coins);
    } else {
      _filteredCoins = _coins.where((coin) {
        return coin.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            coin.symbol.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  Future<void> refresh() async {
    await fetchCoins();
  }
}
