import '../entities/booking.dart';

/// Contract for persisting and querying client photography bookings.
abstract interface class BookingRepository {
  List<Booking> getAllBookings();
  List<Booking> getBookingsForDate(DateTime date);
  Booking createBooking(Booking booking);
  Booking updateBookingStatus(String bookingId, BookingStatus status);
}
