import 'package:equatable/equatable.dart';

/// Decimal-safe monetary amount stored in integer minor units (1/100ths, e.g. paise).
/// Uses string digit parsing only so binary floating-point arithmetic is never involved.
class MoneyAmount extends Equatable implements Comparable<MoneyAmount> {
  const MoneyAmount._(this.minorUnits);

  factory MoneyAmount.fromMinorUnits(int minorUnits) {
    if (minorUnits < 0) {
      throw ArgumentError.value(
        minorUnits,
        'minorUnits',
        'MoneyAmount cannot be negative',
      );
    }
    return MoneyAmount._(minorUnits);
  }

  static final RegExp _decimalPattern = RegExp(r'^\d+(?:\.\d{1,2})?$');

  static MoneyAmount? tryParse(String? raw) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty || !_decimalPattern.hasMatch(trimmed)) {
      return null;
    }
    final parts = trimmed.split('.');
    final whole = int.tryParse(parts[0]);
    if (whole == null) return null;

    final fracRaw = parts.length > 1 ? parts[1] : '';
    final fracPadded = fracRaw.padRight(2, '0');
    final frac = int.tryParse(fracPadded);
    if (frac == null) return null;

    return MoneyAmount._((whole * 100) + frac);
  }

  static String? validateNonNegativePrice(String? raw) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty) return 'Selling price is required';
    if (trimmed.startsWith('-')) return 'Selling price cannot be negative';
    if (!_decimalPattern.hasMatch(trimmed)) {
      return 'Enter a valid price with up to 2 decimal places';
    }
    return null;
  }

  final int minorUnits;

  /// Canonical API decimal string, e.g. "1499.50".
  String toDecimalString() {
    final whole = minorUnits ~/ 100;
    final frac = (minorUnits % 100).toString().padLeft(2, '0');
    return '$whole.$frac';
  }

  /// Display string with currency symbol, e.g. "₹1499.50".
  String formatRupees() => '₹${toDecimalString()}';

  @override
  int compareTo(MoneyAmount other) => minorUnits.compareTo(other.minorUnits);

  @override
  List<Object?> get props => [minorUnits];
}
