import '../../core/utils/date_formatter.dart';
import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';

/// Reactive in-memory booking store shared between storefront booking checkout
/// and the photographer CMS dashboard.
class InMemoryBookingRepository implements BookingRepository {
  InMemoryBookingRepository({required List<Booking> initialBookings})
    : _bookings = List<Booking>.from(initialBookings);

  final List<Booking> _bookings;
  final List<void Function()> _listeners = [];

  void addListener(void Function() listener) => _listeners.add(listener);

  void removeListener(void Function() listener) => _listeners.remove(listener);

  void _notify() {
    for (final listener in List<void Function()>.of(_listeners)) {
      listener();
    }
  }

  @override
  List<Booking> getAllBookings() => List<Booking>.unmodifiable(_bookings);

  @override
  List<Booking> getBookingsForDate(DateTime date) {
    return List<Booking>.unmodifiable(
      _bookings.where((booking) => DateFormatter.isSameDay(booking.date, date)),
    );
  }

  @override
  Booking createBooking(Booking booking) {
    _bookings.insert(0, booking);
    _notify();
    return booking;
  }

  @override
  Booking updateBookingStatus(String bookingId, BookingStatus status) {
    final index = _bookings.indexWhere((b) => b.id == bookingId);
    if (index == -1) {
      throw ArgumentError.value(bookingId, 'bookingId', 'Booking not found');
    }
    final updated = _bookings[index].copyWith(status: status);
    _bookings[index] = updated;
    _notify();
    return updated;
  }
}
