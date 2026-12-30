import '../entities/booking.dart';
import '../repositories/booking_repository.dart';

/// Updates a booking's lifecycle status from the photographer CMS.
class UpdateBookingStatus {
  const UpdateBookingStatus({required BookingRepository bookingRepository})
    : _bookingRepository = bookingRepository;

  final BookingRepository _bookingRepository;

  Booking call({
    required String bookingId,
    required BookingStatus newStatus,
  }) {
    return _bookingRepository.updateBookingStatus(bookingId, newStatus);
  }
}
