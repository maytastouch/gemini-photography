/// Pure-Dart date & calendar formatting helpers (no external locale dependency).
abstract final class DateFormatter {
  static const List<String> monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static const List<String> shortMonthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<String> weekdayLabels = [
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
  ];

  static const List<String> fullWeekdayNames = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  static String formatMonthYear(DateTime date) {
    return '${monthNames[date.month - 1]} ${date.year}';
  }

  static String formatShortDate(DateTime date) {
    return '${shortMonthNames[date.month - 1]} ${date.day}, ${date.year}';
  }

  static String formatLongDate(DateTime date) {
    final weekday = fullWeekdayNames[date.weekday - 1];
    return '$weekday, ${monthNames[date.month - 1]} ${date.day}, ${date.year}';
  }

  static String formatDuration(int minutes) {
    final hours = minutes ~/ 60;
    final remMinutes = minutes % 60;
    if (hours == 0) return '$remMinutes min';
    if (remMinutes == 0) return hours == 1 ? '1 hour' : '$hours hours';
    return '${hours}h ${remMinutes}m';
  }

  /// Normalizes a [DateTime] to midnight (year, month, day only).
  static DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

  /// Stable ISO-like key `YYYY-MM-DD` for date map lookups.
  static String dateKey(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Returns whether two dates fall on the exact same calendar day.
  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Returns the leading empty cell count (Sunday = 0 ... Saturday = 6)
  /// and total number of days in the given month.
  static ({int leadingEmptyDays, int daysInMonth}) monthGridMetrics(int year, int month) {
    final firstOfMonth = DateTime(year, month, 1);
    final leadingEmptyDays = firstOfMonth.weekday % 7; // Sunday(7) -> 0, Mon(1) -> 1
    final daysInMonth = DateTime(year, month + 1, 0).day;
    return (leadingEmptyDays: leadingEmptyDays, daysInMonth: daysInMonth);
  }
}
