import 'package:gemini_photography/data/datasources/mock_studio_seed.dart';
import 'package:gemini_photography/data/repositories/in_memory_booking_repository.dart';
import 'package:gemini_photography/domain/entities/booking.dart';
import 'package:gemini_photography/domain/usecases/update_booking_status.dart';
import 'package:gemini_photography/presentation/state/cms_controller.dart';
import 'package:test/test.dart';

void main() {
  group('CmsController', () {
    late InMemoryBookingRepository repo;
    late CmsController controller;
    final referenceDate = DateTime(2027, 1, 10);

    setUp(() {
      repo = InMemoryBookingRepository(
        initialBookings: MockStudioSeed.initialBookings(referenceDate: referenceDate),
      );
      controller = CmsController(
        bookingRepository: repo,
        updateBookingStatus: UpdateBookingStatus(bookingRepository: repo),
        clock: () => referenceDate,
      );
    });

    test('computes studio KPIs and aggregates unique client directory', () {
      final stats = controller.stats;
      expect(stats.totalBookings, equals(repo.getAllBookings().length));
      expect(stats.pendingCount, greaterThanOrEqualTo(1));
      expect(stats.confirmedRevenueCents, greaterThan(0));
      expect(controller.clientSummaries, isNotEmpty);
    });

    test('filters bookings by status and search query', () {
      controller.setStatusFilter(BookingStatus.pending);
      expect(
        controller.filteredBookings.every((b) => b.status == BookingStatus.pending),
        isTrue,
      );

      controller.setStatusFilter(null);
      final target = repo.getAllBookings().first;
      controller.setSearchQuery(target.clientName.split(' ').first);
      expect(
        controller.filteredBookings.any((b) => b.id == target.id),
        isTrue,
      );
    });

    test('updates booking status and keeps selected drawer booking synced', () {
      final pending = repo.getAllBookings().firstWhere((b) => b.status == BookingStatus.pending);
      controller.selectBooking(pending.id);
      expect(controller.selectedBooking?.status, equals(BookingStatus.pending));

      controller.updateStatus(pending.id, BookingStatus.confirmed);
      expect(controller.selectedBooking?.status, equals(BookingStatus.confirmed));
    });
  });
}
