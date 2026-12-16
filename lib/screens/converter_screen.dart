import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/rate_bundle.dart';
import '../services/rates_service.dart';
import '../services/settings_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/brand_logo.dart';

enum _UiState { loading, ready, error }

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final _settings = SettingsService.instance;
  final _rates = RatesService.instance;
  final _amountController = TextEditingController(text: '100');

  _UiState _state = _UiState.loading;
  RateBundle? _bundle;
  String? _error;
  late String _from;
  late String _to;

  @override
  void initState() {
    super.initState();
    _from = 'USD';
    _to = 'EUR';
    _bootstrap();
    _amountController.addListener(() => setState(() {}));
  }

  Future<void> _bootstrap() async {
    await _settings.load();
    _from = _settings.defaultFrom;
    _to = _settings.defaultTo;
    await _load();
  }

  Future<void> _reloadSettings() async {
    await _settings.load();
    setState(() {
      _from = _settings.defaultFrom;
      _to = _settings.defaultTo;
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _state = _UiState.loading;
      _error = null;
    });
    try {
      final bundle = await _rates.fetchOrCache(
        base: 'USD',
        allowOffline: _settings.preferOfflineWhenUnavailable,
      );
      if (!mounted) return;
      final currencies = bundle.currencies;
      setState(() {
        _bundle = bundle;
        if (!currencies.contains(_from)) _from = bundle.base;
        if (!currencies.contains(_to)) {
          _to = currencies.firstWhere((c) => c != _from, orElse: () => bundle.base);
        }
        _state = _UiState.ready;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.toString();
        _state = _UiState.error;
      });
    }
  }

  double get _amount => double.tryParse(_amountController.text) ?? 0;

  double get _result {
    final bundle = _bundle;
    if (bundle == null) return 0;
    try {
      return bundle.convert(_amount, _from, _to);
    } catch (_) {
      return 0;
    }
  }

  void _swap() {
    setState(() {
      final tmp = _from;
      _from = _to;
      _to = tmp;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(onSettingsChanged: _reloadSettings),
      appBar: AppBar(
        title: const Row(
          children: [
            BrandIconMark(size: 28),
            SizedBox(width: 10),
            Flexible(
              child: Text(
                'Currency Converter',
                style: TextStyle(fontWeight: FontWeight.w800),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh rates',
            onPressed: _state == _UiState.loading ? null : _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(child: _body()),
    );
  }

  Widget _body() {
    switch (_state) {
      case _UiState.loading:
        return const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Fetching live FX rates…', style: TextStyle(color: FxColors.muted)),
            ],
          ),
        );
      case _UiState.error:
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.wifi_off, size: 64, color: FxColors.muted),
              const SizedBox(height: 16),
              const Text(
                'Rates unavailable',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: FxColors.emerald,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _error ?? 'Unknown error',
                textAlign: TextAlign.center,
                style: const TextStyle(color: FxColors.muted, height: 1.4),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _load,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ),
        );
      case _UiState.ready:
        final bundle = _bundle!;
        final currencies = bundle.currencies;
        return RefreshIndicator(
          onRefresh: _load,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              const Text(
                'LIVE RATES · OFFLINE CACHE · JSON',
                style: TextStyle(
                  color: FxColors.muted,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 8),
              if (bundle.fromCache)
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: FxColors.gold.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Offline mode — using last saved rates from ${bundle.date}',
                    style: const TextStyle(color: FxColors.ink),
                  ),
                )
              else
                Text(
                  'Live rates · ${bundle.date} · base ${bundle.base}',
                  style: const TextStyle(color: FxColors.muted),
                ),
              const SizedBox(height: 16),
              TextField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                decoration: const InputDecoration(
                  labelText: 'Amount',
                  filled: true,
                  fillColor: Colors.white70,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(child: _currencyDropdown(true, currencies)),
                  IconButton(
                    onPressed: _swap,
                    icon: const Icon(Icons.swap_horiz, color: FxColors.emerald),
                  ),
                  Expanded(child: _currencyDropdown(false, currencies)),
                ],
              ),
              const SizedBox(height: 22),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: FxColors.emerald,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'CONVERTED',
                      style: TextStyle(
                        color: FxColors.gold,
                        letterSpacing: 1.4,
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${_result.toStringAsFixed(2)} $_to',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$_amount $_from → $_to',
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.75)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Updated ${_formatTime(bundle.fetchedAt)}'
                '${bundle.fromCache ? ' (cached)' : ''}',
                style: const TextStyle(color: FxColors.muted),
              ),
            ],
          ),
        );
    }
  }

  Widget _currencyDropdown(bool isFrom, List<String> currencies) {
    final value = isFrom ? _from : _to;
    return DropdownButtonFormField<String>(
      value: currencies.contains(value) ? value : currencies.first,
      decoration: InputDecoration(
        labelText: isFrom ? 'From' : 'To',
        filled: true,
        fillColor: Colors.white70,
        border: const OutlineInputBorder(),
      ),
      items: currencies
          .map((c) => DropdownMenuItem(value: c, child: Text(c)))
          .toList(),
      onChanged: (v) {
        if (v == null) return;
        setState(() {
          if (isFrom) {
            _from = v;
          } else {
            _to = v;
          }
        });
      },
    );
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}
