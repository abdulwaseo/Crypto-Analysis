import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/coin.dart';

class ApiService {
  static const String baseUrl = 'https://api.coingecko.com/api/v3';

  Future<List<Coin>> getCoins({
    String vsCurrency = 'usd',
    int page = 1,
    int perPage = 100,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/coins/markets?vs_currency=$vsCurrency&order=market_cap_desc&per_page=$perPage&page=$page&sparkline=true&price_change_percentage=7d'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((coin) => Coin.fromJson(coin)).toList();
      } else {
        throw Exception('Failed to load coins: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Coin> getCoinDetails(String id, {String vsCurrency = 'usd'}) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/coins/markets?vs_currency=$vsCurrency&ids=$id&order=market_cap_desc&per_page=1&page=1&sparkline=true&price_change_percentage=7d'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        if (data.isNotEmpty) {
          return Coin.fromJson(data.first);
        }
        throw Exception('Coin not found');
      } else {
        throw Exception('Failed to load coin details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}