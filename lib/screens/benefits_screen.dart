import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BenefitsScreen extends StatelessWidget {
  const BenefitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Benefits')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: const [
          _Benefit(
            icon: Icons.public,
            title: 'Live API rates',
            body: 'Practice HTTP calls to a public FX API without needing an API key.',
          ),
          _Benefit(
            icon: Icons.offline_pin,
            title: 'Offline last rates',
            body: 'Cached JSON means converters still work when the network drops.',
          ),
          _Benefit(
            icon: Icons.calculate_outlined,
            title: 'Derived UI values',
            body: 'Amount + pair selection update the result live — classic form/state practice.',
          ),
          _Benefit(
            icon: Icons.error_outline,
            title: 'Loading & error states',
            body: 'Clear screens for fetching, success, and failure paths.',
          ),
        ],
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit({required this.icon, required this.title, required this.body});
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: FxColors.emerald, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: FxColors.emerald,
                  ),
                ),
                const SizedBox(height: 4),
                Text(body, style: const TextStyle(color: FxColors.muted, height: 1.45)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
