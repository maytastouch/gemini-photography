import 'package:gemini_photography/domain/entities/booking.dart';
import 'package:gemini_photography/domain/entities/photography_package.dart';
import 'package:gemini_photography/domain/repositories/booking_repository.dart';
import 'package:gemini_photography/domain/usecases/create_booking.dart';
import 'package:gemini_photography/domain/usecases/get_available_slots.dart';
import 'package:test/test.dart';

class _InMemoryTestRepo implements BookingRepository {
  final List<Booking> items = [];

  @override
  List<Booking> getAllBookings() => List.unmodifiable(items);

  @override
  List<Booking> getBookingsForDate(DateTime date) => items
      .where(
        (b) => b.date.year == date.year && b.date.month == date.month && b.date.day == date.day,
      )
      .toList();

  @override
  Booking createBooking(Booking booking) {
    items.add(booking);
    return booking;
  }

  @override
  Booking updateBookingStatus(String bookingId, BookingStatus status) {
    final i = items.indexWhere((b) => b.id == bookingId);
    final updated = items[i].copyWith(status: status);
    items[i] = updated;
    return updated;
  }
}

void main() {
  final today = DateTime(2027, 1, 10);
  final bookingDate = DateTime(2027, 1, 12); // Tuesday

  const testPackage = PhotographyPackage(
    id: 'pkg-signature',
    title: 'Signature Lifestyle Story',
    subtitle: 'Natural light storytelling',
    category: 'Lifestyle',
    priceCents: 95000,
    durationMinutes: 120,
    deliverableCount: 65,
    turnaroundDays: 10,
    features: ['2 hours shooting', '65 edited photos'],
    imageAssetKey: 'pkg_signature',
    isPopular: true,
    addOns: [
      PackageAddOn(id: 'addon-rush', title: '48-Hour Rush Delivery', priceCents: 18000),
      PackageAddOn(id: 'addon-prints', title: 'Fine Art Print Box', priceCents: 24000),
    ],
  );

  group('CreateBooking', () {
    late _InMemoryTestRepo repo;
    late CreateBooking createBooking;

    setUp(() {
      repo = _InMemoryTestRepo();
      createBooking = CreateBooking(
        bookingRepository: repo,
        getAvailableSlots: GetAvailableSlots(bookingRepository: repo, clock: () => today),
        clock: () => today,
      );
    });

    test('creates a pending booking with reference code and add-on pricing', () {
      final booking = createBooking(
        CreateBookingRequest(
          package: testPackage,
          date: bookingDate,
          timeSlotLabel: '13:30',
          selectedAddOnIds: const ['addon-rush'],
          clientName: 'Elena Vance',
          clientEmail: 'elena@example.com',
          clientPhone: '+1 555 220 9812',
          locationNotes: 'Golden hour coastal dunes',
        ),
      );

      expect(booking.referenceCode, startsWith('GEM-2027-'));
      expect(booking.totalPriceCents, equals(113000)); // 95000 + 18000
      expect(booking.status, equals(BookingStatus.pending));
      expect(booking.clientName, equals('Elena Vance'));
      expect(repo.items, hasLength(1));
    });

    test('throws validation error when client details are missing or invalid', () {
      expect(
        () => createBooking(
          CreateBookingRequest(
            package: testPackage,
            date: bookingDate,
            timeSlotLabel: '13:30',
            selectedAddOnIds: const [],
            clientName: ' ',
            clientEmail: 'invalid-email',
            clientPhone: '12',
            locationNotes: '',
          ),
        ),
        throwsA(
          isA<BookingValidationException>().having(
            (e) => e.fieldErrors.keys,
            'fieldErrors',
            containsAll(['clientName', 'clientEmail', 'clientPhone']),
          ),
        ),
      );
    });

    test('prevents double-booking an already occupied time slot', () {
      createBooking(
        CreateBookingRequest(
          package: testPackage,
          date: bookingDate,
          timeSlotLabel: '13:30',
          selectedAddOnIds: const [],
          clientName: 'First Client',
          clientEmail: 'first@example.com',
          clientPhone: '+1 555 000 1111',
          locationNotes: '',
        ),
      );

      expect(
        () => createBooking(
          CreateBookingRequest(
            package: testPackage,
            date: bookingDate,
            timeSlotLabel: '13:30',
            selectedAddOnIds: const [],
            clientName: 'Second Client',
            clientEmail: 'second@example.com',
            clientPhone: '+1 555 000 2222',
            locationNotes: '',
          ),
        ),
        throwsA(
          isA<BookingValidationException>().having(
            (e) => e.fieldErrors['timeSlot'],
            'timeSlot error',
            isNotNull,
          ),
        ),
      );
    });
  });
}
