import 'package:flutter/material.dart';

import '../services/settings_service.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _settings = SettingsService.instance;
  bool _ready = false;

  static const currencies = [
    'USD', 'EUR', 'GBP', 'PKR', 'INR', 'CAD', 'AUD', 'JPY', 'CHF',
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _settings.load();
    setState(() => _ready = true);
  }

  Future<void> _persist() async {
    await _settings.save();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                DropdownButtonFormField<String>(
                  value: currencies.contains(_settings.defaultFrom)
                      ? _settings.defaultFrom
                      : 'USD',
                  decoration: const InputDecoration(
                    labelText: 'Default from currency',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white70,
                  ),
                  items: currencies
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) async {
                    if (v == null) return;
                    setState(() => _settings.defaultFrom = v);
                    await _persist();
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: currencies.contains(_settings.defaultTo)
                      ? _settings.defaultTo
                      : 'EUR',
                  decoration: const InputDecoration(
                    labelText: 'Default to currency',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white70,
                  ),
                  items: currencies
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) async {
                    if (v == null) return;
                    setState(() => _settings.defaultTo = v);
                    await _persist();
                  },
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  title: const Text('Use last rates offline'),
                  subtitle: const Text(
                    'If the network fails, convert with the last saved rates',
                  ),
                  value: _settings.preferOfflineWhenUnavailable,
                  activeColor: FxColors.emerald,
                  onChanged: (v) async {
                    setState(() => _settings.preferOfflineWhenUnavailable = v);
                    await _persist();
                  },
                ),
              ],
            ),
    );
  }
}
