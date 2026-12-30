import '../../core/utils/date_formatter.dart';
import '../entities/booking.dart';
import '../entities/time_slot.dart';
import '../repositories/booking_repository.dart';

/// Standard studio session start times offered Monday through Saturday.
const List<({int hour, int minute, String label})> kStandardStudioSlots = [
  (hour: 9, minute: 0, label: '09:00'),
  (hour: 11, minute: 0, label: '11:00'),
  (hour: 13, minute: 30, label: '13:30'),
  (hour: 15, minute: 30, label: '15:30'),
  (hour: 17, minute: 0, label: '17:00'),
];

/// Computes available and occupied booking slots for a given date and duration.
class GetAvailableSlots {
  const GetAvailableSlots({
    required BookingRepository bookingRepository,
    DateTime Function()? clock,
  }) : _bookingRepository = bookingRepository,
       _clock = clock ?? DateTime.now;

  final BookingRepository _bookingRepository;
  final DateTime Function() _clock;

  DayAvailability call({
    required DateTime date,
    required int requestedDurationMinutes,
  }) {
    final normalizedDate = DateFormatter.dateOnly(date);
    final today = DateFormatter.dateOnly(_clock());

    if (normalizedDate.isBefore(today)) {
      return DayAvailability(
        date: normalizedDate,
        isStudioOpen: false,
        slots: const [],
        closedReason: 'Past dates are unavailable for booking.',
      );
    }

    if (normalizedDate.weekday == DateTime.sunday) {
      return DayAvailability(
        date: normalizedDate,
        isStudioOpen: false,
        slots: const [],
        closedReason: 'Studio is closed on Sundays for family & archival editing.',
      );
    }

    final activeBookings = _bookingRepository
        .getBookingsForDate(normalizedDate)
        .where((b) => b.status != BookingStatus.cancelled)
        .toList();

    final slots = <TimeSlot>[];
    for (final template in kStandardStudioSlots) {
      final candidateStart = template.hour * 60 + template.minute;
      final candidateEnd = candidateStart + requestedDurationMinutes;

      final hasOverlap = activeBookings.any((existing) {
        return candidateStart < existing.endMinutesFromMidnight &&
            candidateEnd > existing.startMinutesFromMidnight;
      });

      slots.add(
        TimeSlot(
          hour: template.hour,
          minute: template.minute,
          label: template.label,
          status: hasOverlap ? SlotStatus.booked : SlotStatus.available,
        ),
      );
    }

    return DayAvailability(
      date: normalizedDate,
      isStudioOpen: true,
      slots: slots,
    );
  }
}
