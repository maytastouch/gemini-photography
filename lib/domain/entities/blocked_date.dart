/// A specific date blocked off by the photographer as unavailable for bookings.
class BlockedDate {
  const BlockedDate({
    required this.date,
    required this.reason,
  });

  final DateTime date;
  final String reason;
}
