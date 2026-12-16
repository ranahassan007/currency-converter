class RateBundle {
  const RateBundle({
    required this.base,
    required this.date,
    required this.rates,
    required this.fetchedAt,
    this.fromCache = false,
  });

  final String base;
  final String date;
  final Map<String, double> rates;
  final DateTime fetchedAt;
  final bool fromCache;

  factory RateBundle.fromFrankfurter(Map<String, dynamic> json) {
    final rawRates = json['rates'] as Map<String, dynamic>;
    return RateBundle(
      base: json['base'] as String,
      date: json['date'] as String,
      rates: rawRates.map((k, v) => MapEntry(k, (v as num).toDouble())),
      fetchedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'base': base,
        'date': date,
        'rates': rates,
        'fetchedAt': fetchedAt.toIso8601String(),
      };

  factory RateBundle.fromJson(Map<String, dynamic> json, {bool fromCache = false}) {
    final rawRates = json['rates'] as Map<String, dynamic>;
    return RateBundle(
      base: json['base'] as String,
      date: json['date'] as String,
      rates: rawRates.map((k, v) => MapEntry(k, (v as num).toDouble())),
      fetchedAt: DateTime.parse(json['fetchedAt'] as String),
      fromCache: fromCache,
    );
  }

  double convert(double amount, String from, String to) {
    if (from == to) return amount;
    // rates are relative to bundle.base
    final fromRate = from == base ? 1.0 : rates[from];
    final toRate = to == base ? 1.0 : rates[to];
    if (fromRate == null || toRate == null) {
      throw ArgumentError('Missing rate for $from or $to');
    }
    final inBase = amount / fromRate;
    return inBase * toRate;
  }

  List<String> get currencies {
    final list = <String>{base, ...rates.keys}.toList()..sort();
    return list;
  }
}
