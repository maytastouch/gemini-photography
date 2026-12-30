import '../../core/utils/date_formatter.dart';
import '../entities/booking.dart';
import '../entities/time_slot.dart';
import '../repositories/booking_repository.dart';
import '../repositories/studio_settings_repository.dart';

/// Standard studio session start times offered on open studio days.
const List<({int hour, int minute, String label})> kStandardStudioSlots = [
  (hour: 9, minute: 0, label: '09:00'),
  (hour: 11, minute: 0, label: '11:00'),
  (hour: 13, minute: 30, label: '13:30'),
  (hour: 15, minute: 30, label: '15:30'),
  (hour: 17, minute: 0, label: '17:00'),
];

/// Computes available and occupied booking slots for a given date and duration,
/// factoring in existing bookings, studio closed weekdays, and photographer blackout dates.
class GetAvailableSlots {
  const GetAvailableSlots({
    required BookingRepository bookingRepository,
    StudioSettingsRepository? studioSettingsRepository,
    DateTime Function()? clock,
  }) : _bookingRepository = bookingRepository,
       _studioSettingsRepository = studioSettingsRepository,
       _clock = clock ?? DateTime.now;

  final BookingRepository _bookingRepository;
  final StudioSettingsRepository? _studioSettingsRepository;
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

    final closedWeekdays =
        _studioSettingsRepository?.getSettings().closedWeekdays ?? const {DateTime.sunday};
    if (closedWeekdays.contains(normalizedDate.weekday)) {
      final weekdayName = DateFormatter.fullWeekdayNames[normalizedDate.weekday - 1];
      return DayAvailability(
        date: normalizedDate,
        isStudioOpen: false,
        slots: const [],
        closedReason: 'Studio is closed on ${weekdayName}s.',
      );
    }

    final blocked = _studioSettingsRepository?.getBlockedDate(normalizedDate);
    if (blocked != null) {
      return DayAvailability(
        date: normalizedDate,
        isStudioOpen: false,
        slots: const [],
        closedReason: blocked.reason,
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
