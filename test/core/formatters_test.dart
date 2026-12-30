import 'package:gemini_photography/core/utils/currency_formatter.dart';
import 'package:gemini_photography/core/utils/date_formatter.dart';
import 'package:test/test.dart';

void main() {
  group('CurrencyFormatter (Namibian Dollars - NAD)', () {
    test('formats whole NAD amounts with N\$ prefix and thousands separators', () {
      expect(CurrencyFormatter.formatNad(0), equals('N\$0'));
      expect(CurrencyFormatter.formatNad(280000), equals('N\$2,800'));
      expect(CurrencyFormatter.formatNad(550000), equals('N\$5,500'));
      expect(CurrencyFormatter.formatNad(1150000), equals('N\$11,500'));
    });

    test('includes cents when non-zero', () {
      expect(CurrencyFormatter.formatNad(45050), equals('N\$450.50'));
      expect(CurrencyFormatter.formatNad(9905), equals('N\$99.05'));
    });
  });

  group('DateFormatter', () {
    test('formats month/year, short date, long date, and duration', () {
      final date = DateTime(2027, 3, 15); // Monday
      expect(DateFormatter.formatMonthYear(date), equals('March 2027'));
      expect(DateFormatter.formatShortDate(date), equals('Mar 15, 2027'));
      expect(DateFormatter.formatLongDate(date), equals('Monday, March 15, 2027'));
      expect(DateFormatter.formatDuration(60), equals('1 hour'));
      expect(DateFormatter.formatDuration(150), equals('2h 30m'));
      expect(DateFormatter.formatDuration(240), equals('4 hours'));
    });

    test('computes month grid metrics with Sunday as first column', () {
      final jan = DateFormatter.monthGridMetrics(2027, 1);
      expect(jan.leadingEmptyDays, equals(5));
      expect(jan.daysInMonth, equals(31));

      final febLeap = DateFormatter.monthGridMetrics(2028, 2);
      expect(febLeap.leadingEmptyDays, equals(2));
      expect(febLeap.daysInMonth, equals(29));
    });

    test('generates stable YYYY-MM-DD keys', () {
      expect(DateFormatter.dateKey(DateTime(2027, 4, 7)), equals('2027-04-07'));
    });
  });
}
