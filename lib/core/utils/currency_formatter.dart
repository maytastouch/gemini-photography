/// Formats integer cent values into Namibian Dollar (NAD / N$) currency strings.
abstract final class CurrencyFormatter {
  static const String symbol = 'N\$';
  static const String code = 'NAD';

  static String formatNad(int cents) {
    final isNegative = cents < 0;
    final absCents = cents.abs();
    final wholeDollars = absCents ~/ 100;
    final remainderCents = absCents % 100;

    final rawWhole = wholeDollars.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < rawWhole.length; i++) {
      if (i > 0 && (rawWhole.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(rawWhole[i]);
    }

    final sign = isNegative ? '-' : '';
    if (remainderCents == 0) {
      return '$sign$symbol${buffer.toString()}';
    }
    final paddedCents = remainderCents.toString().padLeft(2, '0');
    return '$sign$symbol${buffer.toString()}.$paddedCents';
  }
}
