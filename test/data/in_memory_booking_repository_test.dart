import 'package:gemini_photography/data/datasources/mock_studio_seed.dart';
import 'package:gemini_photography/data/repositories/in_memory_booking_repository.dart';
import 'package:gemini_photography/domain/entities/booking.dart';
import 'package:test/test.dart';

void main() {
  group('InMemoryBookingRepository', () {
    test('seeds initial bookings and notifies listeners when mutated', () {
      final now = DateTime(2027, 1, 10);
      final repo = InMemoryBookingRepository(
        initialBookings: MockStudioSeed.initialBookings(referenceDate: now),
      );

      var changeCount = 0;
      repo.addListener(() => changeCount++);

      final initialCount = repo.getAllBookings().length;
      expect(initialCount, greaterThanOrEqualTo(4));

      final created = Booking(
        id: 'bk-new',
        referenceCode: 'GEM-2027-0999',
        packageId: 'pkg-essentials',
        packageTitle: 'Essentials Portrait',
        date: DateTime(2027, 1, 20),
        startHour: 11,
        startMinute: 0,
        timeSlotLabel: '11:00',
        durationMinutes: 60,
        totalPriceCents: 45000,
        addOnIds: const [],
        clientName: 'Noah Reed',
        clientEmail: 'noah@example.com',
        clientPhone: '+1 555 882 1190',
        locationNotes: 'Loft daylight',
        status: BookingStatus.pending,
        createdAt: now,
      );

      repo.createBooking(created);
      expect(repo.getAllBookings(), hasLength(initialCount + 1));
      expect(changeCount, equals(1));

      final updated = repo.updateBookingStatus('bk-new', BookingStatus.confirmed);
      expect(updated.status, equals(BookingStatus.confirmed));
      expect(changeCount, equals(2));
    });
  });
}
