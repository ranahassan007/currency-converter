import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class HowToUseScreen extends StatelessWidget {
  const HowToUseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('How to use')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: const [
          _Step(
            number: '1',
            title: 'Load live rates',
            body:
                'On open, the app fetches FX rates from the Frankfurter API and parses JSON.',
          ),
          _Step(
            number: '2',
            title: 'Enter an amount',
            body: 'Type a number, pick From / To currencies, and see the converted total.',
          ),
          _Step(
            number: '3',
            title: 'Swap currencies',
            body: 'Tap the swap icon to reverse From and To.',
          ),
          _Step(
            number: '4',
            title: 'Go offline safely',
            body:
                'Rates are cached. If the network fails, the last saved rates still convert amounts.',
          ),
          _Step(
            number: '5',
            title: 'Refresh',
            body: 'Pull down or tap refresh to pull the newest live rates.',
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.title, required this.body});
  final String number;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: FxColors.emerald,
            foregroundColor: FxColors.gold,
            child: Text(number, style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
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
