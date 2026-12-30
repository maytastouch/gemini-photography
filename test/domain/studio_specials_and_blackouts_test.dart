import 'package:gemini_photography/data/repositories/in_memory_booking_repository.dart';
import 'package:gemini_photography/data/repositories/in_memory_studio_settings_repository.dart';
import 'package:gemini_photography/domain/entities/blocked_date.dart';
import 'package:gemini_photography/domain/entities/studio_special.dart';
import 'package:gemini_photography/domain/usecases/get_available_slots.dart';
import 'package:test/test.dart';

void main() {
  group('StudioSpecial discount math', () {
    test('calculates discounted NAD cents accurately', () {
      const special = StudioSpecial(
        id: 'sp-1',
        title: 'Winter Golden Hour',
        code: 'GOLDEN15',
        discountPercent: 15,
        validUntilLabel: 'Valid through Jan 31',
        isActive: true,
      );

      // 15% off N$5,500 (550000 cents) = N$4,675 (467500 cents)
      expect(special.applyDiscountCents(550000), equals(467500));
      expect(special.appliesToPackage('pkg-signature'), isTrue);
    });

    test('scopes package-specific discounts only to matching package', () {
      const pkgSpecial = StudioSpecial(
        id: 'sp-2',
        title: 'Editorial Launch Offer',
        code: 'EDIT20',
        discountPercent: 20,
        targetPackageId: 'pkg-editorial',
        validUntilLabel: 'Limited slots',
        isActive: true,
      );

      expect(pkgSpecial.appliesToPackage('pkg-editorial'), isTrue);
      expect(pkgSpecial.appliesToPackage('pkg-essentials'), isFalse);
    });
  });

  group('Photographer Blocked Dates in GetAvailableSlots', () {
    test('marks photographer-blocked dates as unavailable with custom reason', () {
      final today = DateTime(2027, 1, 10);
      final blockedWednesday = DateTime(2027, 1, 13);

      final settingsRepo = InMemoryStudioSettingsRepository(
        initialBlockedDates: [
          BlockedDate(date: blockedWednesday, reason: 'Destination shoot in Swakopmund'),
        ],
      );

      final useCase = GetAvailableSlots(
        bookingRepository: InMemoryBookingRepository(initialBookings: []),
        studioSettingsRepository: settingsRepo,
        clock: () => today,
      );

      final blockedResult = useCase(date: blockedWednesday, requestedDurationMinutes: 60);
      expect(blockedResult.isStudioOpen, isFalse);
      expect(blockedResult.closedReason, contains('Swakopmund'));
      expect(blockedResult.slots, isEmpty);

      // Unblocking reopens the date immediately
      settingsRepo.unblockDate(blockedWednesday);
      final reopenedResult = useCase(date: blockedWednesday, requestedDurationMinutes: 60);
      expect(reopenedResult.isStudioOpen, isTrue);
      expect(reopenedResult.slots, hasLength(5));
    });
  });
}
