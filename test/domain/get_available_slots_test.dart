import 'package:gemini_photography/domain/entities/booking.dart';
import 'package:gemini_photography/domain/entities/time_slot.dart';
import 'package:gemini_photography/domain/repositories/booking_repository.dart';
import 'package:gemini_photography/domain/usecases/get_available_slots.dart';
import 'package:test/test.dart';

class _FakeBookingRepository implements BookingRepository {
  _FakeBookingRepository(this._bookings);

  final List<Booking> _bookings;

  @override
  List<Booking> getAllBookings() => List.unmodifiable(_bookings);

  @override
  List<Booking> getBookingsForDate(DateTime date) {
    return _bookings
        .where(
          (b) => b.date.year == date.year && b.date.month == date.month && b.date.day == date.day,
        )
        .toList();
  }

  @override
  Booking createBooking(Booking booking) {
    _bookings.add(booking);
    return booking;
  }

  @override
  Booking updateBookingStatus(String bookingId, BookingStatus status) {
    final index = _bookings.indexWhere((b) => b.id == bookingId);
    if (index == -1) throw StateError('Not found');
    final updated = _bookings[index].copyWith(status: status);
    _bookings[index] = updated;
    return updated;
  }
}

void main() {
  group('GetAvailableSlots', () {
    final today = DateTime(2027, 1, 10); // Sunday
    final openMonday = DateTime(2027, 1, 11); // Monday
    final closedSunday = DateTime(2027, 1, 17); // Sunday
    final pastSaturday = DateTime(2027, 1, 9); // Saturday before today

    test('returns all standard studio slots as available on an unbooked open day', () {
      final useCase = GetAvailableSlots(
        bookingRepository: _FakeBookingRepository([]),
        clock: () => today,
      );

      final result = useCase(date: openMonday, requestedDurationMinutes: 90);

      expect(result.isStudioOpen, isTrue);
      expect(result.slots, hasLength(5));
      expect(result.slots.every((s) => s.status == SlotStatus.available), isTrue);
    });

    test('marks Sundays as closed with no bookable slots', () {
      final useCase = GetAvailableSlots(
        bookingRepository: _FakeBookingRepository([]),
        clock: () => today,
      );

      final result = useCase(date: closedSunday, requestedDurationMinutes: 90);

      expect(result.isStudioOpen, isFalse);
      expect(result.closedReason, contains('Sunday'));
      expect(result.slots, isEmpty);
    });

    test('marks past dates as unavailable', () {
      final useCase = GetAvailableSlots(
        bookingRepository: _FakeBookingRepository([]),
        clock: () => today,
      );

      final result = useCase(date: pastSaturday, requestedDurationMinutes: 90);

      expect(result.isStudioOpen, isFalse);
      expect(result.slots, isEmpty);
    });

    test('marks booked and overlapping slots as booked while ignoring cancelled bookings', () {
      final existingBookings = [
        Booking(
          id: 'b-1',
          referenceCode: 'GEM-2027-0001',
          packageId: 'pkg-signature',
          packageTitle: 'Signature Lifestyle Story',
          date: openMonday,
          startHour: 9,
          startMinute: 0,
          timeSlotLabel: '09:00',
          durationMinutes: 180, // 09:00 - 12:00 overlaps 11:00 slot
          totalPriceCents: 95000,
          addOnIds: const [],
          clientName: 'Maya Lin',
          clientEmail: 'maya@example.com',
          clientPhone: '+1 555 0100',
          locationNotes: 'Studio loft',
          status: BookingStatus.confirmed,
          createdAt: today,
        ),
        Booking(
          id: 'b-2',
          referenceCode: 'GEM-2027-0002',
          packageId: 'pkg-essentials',
          packageTitle: 'Essentials Portrait',
          date: openMonday,
          startHour: 15,
          startMinute: 30,
          timeSlotLabel: '15:30',
          durationMinutes: 60,
          totalPriceCents: 45000,
          addOnIds: const [],
          clientName: 'Cancelled Client',
          clientEmail: 'cancel@example.com',
          clientPhone: '+1 555 0199',
          locationNotes: '',
          status: BookingStatus.cancelled,
          createdAt: today,
        ),
      ];

      final useCase = GetAvailableSlots(
        bookingRepository: _FakeBookingRepository(existingBookings),
        clock: () => today,
      );

      final result = useCase(date: openMonday, requestedDurationMinutes: 90);
      final byLabel = {for (final slot in result.slots) slot.label: slot.status};

      expect(byLabel['09:00'], equals(SlotStatus.booked));
      expect(byLabel['11:00'], equals(SlotStatus.booked));
      expect(byLabel['13:30'], equals(SlotStatus.available));
      expect(byLabel['15:30'], equals(SlotStatus.available)); // cancelled booking freed slot
      expect(byLabel['17:00'], equals(SlotStatus.available));
    });
  });
}
