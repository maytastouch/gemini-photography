import '../../core/utils/date_formatter.dart';
import '../entities/booking.dart';
import '../entities/photography_package.dart';
import '../entities/time_slot.dart';
import '../repositories/booking_repository.dart';
import 'get_available_slots.dart';

/// Input payload required to submit a new client booking.
class CreateBookingRequest {
  const CreateBookingRequest({
    required this.package,
    required this.date,
    required this.timeSlotLabel,
    required this.selectedAddOnIds,
    required this.clientName,
    required this.clientEmail,
    required this.clientPhone,
    required this.locationNotes,
  });

  final PhotographyPackage package;
  final DateTime date;
  final String timeSlotLabel;
  final List<String> selectedAddOnIds;
  final String clientName;
  final String clientEmail;
  final String clientPhone;
  final String locationNotes;
}

/// Structured validation error returned when booking rules are violated.
class BookingValidationException implements Exception {
  const BookingValidationException(this.fieldErrors);

  final Map<String, String> fieldErrors;

  @override
  String toString() => 'BookingValidationException($fieldErrors)';
}

/// Validates and persists a new client photography booking.
class CreateBooking {
  CreateBooking({
    required BookingRepository bookingRepository,
    required GetAvailableSlots getAvailableSlots,
    DateTime Function()? clock,
  }) : _bookingRepository = bookingRepository,
       _getAvailableSlots = getAvailableSlots,
       _clock = clock ?? DateTime.now;

  final BookingRepository _bookingRepository;
  final GetAvailableSlots _getAvailableSlots;
  final DateTime Function() _clock;

  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  Booking call(CreateBookingRequest request) {
    final errors = <String, String>{};
    final trimmedName = request.clientName.trim();
    final trimmedEmail = request.clientEmail.trim();
    final trimmedPhone = request.clientPhone.trim();

    if (trimmedName.length < 2) {
      errors['clientName'] = 'Please enter your full name.';
    }
    if (!_emailRegex.hasMatch(trimmedEmail)) {
      errors['clientEmail'] = 'Please enter a valid email address.';
    }
    final digitsOnly = trimmedPhone.replaceAll(RegExp(r'\D'), '');
    if (digitsOnly.length < 7) {
      errors['clientPhone'] = 'Please enter a valid phone number.';
    }

    final availability = _getAvailableSlots(
      date: request.date,
      requestedDurationMinutes: request.package.durationMinutes,
    );

    TimeSlot? matchingSlot;
    if (!availability.isStudioOpen) {
      errors['date'] = availability.closedReason ?? 'Selected date is unavailable.';
    } else {
      for (final slot in availability.slots) {
        if (slot.label == request.timeSlotLabel) {
          matchingSlot = slot;
          break;
        }
      }
      if (matchingSlot == null || !matchingSlot.isAvailable) {
        errors['timeSlot'] = 'That time slot is no longer available. Please choose another.';
      }
    }

    if (errors.isNotEmpty) {
      throw BookingValidationException(errors);
    }

    final now = _clock();
    final sequence = _bookingRepository.getAllBookings().length + 101;
    final refCode = 'GEM-${request.date.year}-${sequence.toString().padLeft(4, '0')}';
    final totalPriceCents = request.package.calculateTotalCents(request.selectedAddOnIds);

    final booking = Booking(
      id: 'bk-$sequence',
      referenceCode: refCode,
      packageId: request.package.id,
      packageTitle: request.package.title,
      date: DateFormatter.dateOnly(request.date),
      startHour: matchingSlot!.hour,
      startMinute: matchingSlot.minute,
      timeSlotLabel: matchingSlot.label,
      durationMinutes: request.package.durationMinutes,
      totalPriceCents: totalPriceCents,
      addOnIds: List<String>.unmodifiable(request.selectedAddOnIds),
      clientName: trimmedName,
      clientEmail: trimmedEmail,
      clientPhone: trimmedPhone,
      locationNotes: request.locationNotes.trim(),
      status: BookingStatus.pending,
      createdAt: now,
    );

    return _bookingRepository.createBooking(booking);
  }
}
