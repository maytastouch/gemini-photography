import 'package:gemini_photography/data/datasources/mock_studio_seed.dart';
import 'package:gemini_photography/data/repositories/in_memory_booking_repository.dart';
import 'package:gemini_photography/data/repositories/in_memory_package_repository.dart';
import 'package:gemini_photography/domain/usecases/create_booking.dart';
import 'package:gemini_photography/domain/usecases/get_available_slots.dart';
import 'package:gemini_photography/presentation/state/booking_controller.dart';
import 'package:test/test.dart';

void main() {
  group('BookingController', () {
    late InMemoryBookingRepository bookingRepo;
    late BookingController controller;
    final today = DateTime(2027, 1, 10); // Sunday

    setUp(() {
      bookingRepo = InMemoryBookingRepository(initialBookings: []);
      final packageRepo = InMemoryPackageRepository(packages: MockStudioSeed.packages);
      final getAvailableSlots = GetAvailableSlots(
        bookingRepository: bookingRepo,
        clock: () => today,
      );
      final createBooking = CreateBooking(
        bookingRepository: bookingRepo,
        getAvailableSlots: getAvailableSlots,
        clock: () => today,
      );

      controller = BookingController(
        packageRepository: packageRepo,
        getAvailableSlots: getAvailableSlots,
        createBooking: createBooking,
        clock: () => today,
      );
    });

    test('pre-selects the featured package and next open studio date', () {
      expect(controller.selectedPackage.isPopular, isTrue);
      // Since today is Sunday Jan 10, next open studio day is Monday Jan 11
      expect(controller.selectedDate, equals(DateTime(2027, 1, 11)));
      expect(controller.dayAvailability.isStudioOpen, isTrue);
    });

    test('updates total price and deposit when toggling add-ons', () {
      final basePrice = controller.selectedPackage.priceCents;
      final firstAddOn = controller.selectedPackage.addOns.first;

      controller.toggleAddOn(firstAddOn.id);
      expect(controller.totalPriceCents, equals(basePrice + firstAddOn.priceCents));
      expect(controller.depositCents, equals(((basePrice + firstAddOn.priceCents) * 0.30).round()));

      controller.toggleAddOn(firstAddOn.id);
      expect(controller.totalPriceCents, equals(basePrice));
    });

    test('validates form fields and submits a live booking into repository', () {
      // Submitting without details surfaces validation errors
      final failed = controller.submitBooking();
      expect(failed, isFalse);
      expect(controller.fieldErrors, isNotEmpty);

      // Select slot and fill valid details
      controller.selectTimeSlot('11:00');
      controller.setClientName('Clara Vance');
      controller.setClientEmail('clara@example.com');
      controller.setClientPhone('+1 555 918 4412');
      controller.setLocationNotes('Warm terrace morning light');

      final succeeded = controller.submitBooking();
      expect(succeeded, isTrue);
      expect(controller.fieldErrors, isEmpty);
      expect(controller.confirmedBooking, isNotNull);
      expect(controller.confirmedBooking!.clientName, equals('Clara Vance'));
      expect(bookingRepo.getAllBookings(), hasLength(1));
    });

    test('navigates between calendar months cleanly', () {
      expect(controller.focusedMonth, equals(DateTime(2027, 1, 1)));
      controller.nextMonth();
      expect(controller.focusedMonth, equals(DateTime(2027, 2, 1)));
      controller.previousMonth();
      expect(controller.focusedMonth, equals(DateTime(2027, 1, 1)));
    });
  });
}
