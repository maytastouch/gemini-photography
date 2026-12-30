import 'package:gemini_photography/domain/entities/booking.dart';
import 'package:gemini_photography/domain/repositories/booking_repository.dart';
import 'package:gemini_photography/domain/usecases/update_booking_status.dart';
import 'package:test/test.dart';

class _StubBookingRepo implements BookingRepository {
  _StubBookingRepo(this._bookings);

  final List<Booking> _bookings;

  @override
  List<Booking> getAllBookings() => List.unmodifiable(_bookings);

  @override
  List<Booking> getBookingsForDate(DateTime date) => const [];

  @override
  Booking createBooking(Booking booking) => booking;

  @override
  Booking updateBookingStatus(String bookingId, BookingStatus status) {
    final index = _bookings.indexWhere((b) => b.id == bookingId);
    if (index == -1) {
      throw ArgumentError.value(bookingId, 'bookingId', 'Booking not found');
    }
    final updated = _bookings[index].copyWith(status: status);
    _bookings[index] = updated;
    return updated;
  }
}

void main() {
  group('UpdateBookingStatus', () {
    test('updates existing booking status to confirmed and completed', () {
      final repo = _StubBookingRepo([
        Booking(
          id: 'bk-101',
          referenceCode: 'GEM-2027-0101',
          packageId: 'pkg-essentials',
          packageTitle: 'Essentials Portrait',
          date: DateTime(2027, 2, 4),
          startHour: 11,
          startMinute: 0,
          timeSlotLabel: '11:00',
          durationMinutes: 60,
          totalPriceCents: 45000,
          addOnIds: const [],
          clientName: 'Sora Takahashi',
          clientEmail: 'sora@example.com',
          clientPhone: '+1 555 210 3300',
          locationNotes: 'Natural studio light',
          status: BookingStatus.pending,
          createdAt: DateTime(2027, 1, 10),
        ),
      ]);

      final useCase = UpdateBookingStatus(bookingRepository: repo);

      final confirmed = useCase(bookingId: 'bk-101', newStatus: BookingStatus.confirmed);
      expect(confirmed.status, equals(BookingStatus.confirmed));

      final completed = useCase(bookingId: 'bk-101', newStatus: BookingStatus.completed);
      expect(completed.status, equals(BookingStatus.completed));
    });

    test('throws when booking ID does not exist', () {
      final useCase = UpdateBookingStatus(bookingRepository: _StubBookingRepo([]));
      expect(
        () => useCase(bookingId: 'missing', newStatus: BookingStatus.confirmed),
        throwsArgumentError,
      );
    });
  });
}
