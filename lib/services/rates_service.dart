import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/rate_bundle.dart';

class RatesException implements Exception {
  RatesException(this.message);
  final String message;
  @override
  String toString() => message;
}

class RatesService {
  RatesService._();
  static final RatesService instance = RatesService._();

  static const _cacheKey = 'fx_rates_v1';

  Future<RateBundle> fetchLatest({String base = 'USD'}) async {
    final uri = Uri.parse('https://api.frankfurter.app/latest?from=$base');
    final response = await http.get(uri).timeout(const Duration(seconds: 12));
    if (response.statusCode != 200) {
      throw RatesException('Rates API error (${response.statusCode}).');
    }
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final bundle = RateBundle.fromFrankfurter(json);
    await _saveCache(bundle);
    return bundle;
  }

  Future<RateBundle> fetchOrCache({
    String base = 'USD',
    bool allowOffline = true,
  }) async {
    try {
      return await fetchLatest(base: base);
    } catch (e) {
      if (!allowOffline) rethrow;
      final cached = await loadCache();
      if (cached != null) return cached;
      throw RatesException(
        'Could not reach live rates and no offline rates are saved yet.',
      );
    }
  }

  Future<void> _saveCache(RateBundle bundle) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cacheKey, jsonEncode(bundle.toJson()));
  }

  Future<RateBundle?> loadCache() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cacheKey);
    if (raw == null) return null;
    return RateBundle.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
      fromCache: true,
    );
  }
}
