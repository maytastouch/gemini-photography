/// Availability state of a single studio booking time slot.
enum SlotStatus {
  available,
  booked,
  unavailable,
}

/// A bookable studio start time on a specific calendar date.
class TimeSlot {
  const TimeSlot({
    required this.hour,
    required this.minute,
    required this.label,
    required this.status,
  });

  final int hour;
  final int minute;
  final String label;
  final SlotStatus status;

  bool get isAvailable => status == SlotStatus.available;

  int get minutesFromMidnight => hour * 60 + minute;
}

/// Computed slot availability for a calendar day.
class DayAvailability {
  const DayAvailability({
    required this.date,
    required this.isStudioOpen,
    required this.slots,
    this.closedReason,
  });

  final DateTime date;
  final bool isStudioOpen;
  final List<TimeSlot> slots;
  final String? closedReason;

  int get availableCount => slots.where((s) => s.isAvailable).length;
}
