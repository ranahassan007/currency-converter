import 'package:currency_converter/models/rate_bundle.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('RateBundle converts using base-relative rates', () {
    final bundle = RateBundle(
      base: 'USD',
      date: '2026-12-16',
      rates: const {'EUR': 0.9, 'GBP': 0.8},
      fetchedAt: DateTime(2026, 12, 16),
    );
    expect(bundle.convert(100, 'USD', 'EUR'), closeTo(90, 0.001));
    expect(bundle.convert(90, 'EUR', 'USD'), closeTo(100, 0.001));
  });

  test('RateBundle round-trips JSON cache', () {
    final bundle = RateBundle(
      base: 'USD',
      date: '2026-12-16',
      rates: const {'EUR': 0.9},
      fetchedAt: DateTime(2026, 12, 16, 10),
    );
    final restored = RateBundle.fromJson(bundle.toJson(), fromCache: true);
    expect(restored.fromCache, isTrue);
    expect(restored.rates['EUR'], 0.9);
  });
}
