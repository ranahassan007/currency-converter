import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  SettingsService._();
  static final SettingsService instance = SettingsService._();

  String defaultFrom = 'USD';
  String defaultTo = 'EUR';
  bool preferOfflineWhenUnavailable = true;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    defaultFrom = prefs.getString('from') ?? 'USD';
    defaultTo = prefs.getString('to') ?? 'EUR';
    preferOfflineWhenUnavailable = prefs.getBool('offline_ok') ?? true;
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('from', defaultFrom);
    await prefs.setString('to', defaultTo);
    await prefs.setBool('offline_ok', preferOfflineWhenUnavailable);
  }
}
