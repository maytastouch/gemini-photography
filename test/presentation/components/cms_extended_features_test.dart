import 'package:gemini_photography/presentation/components/cms/cms_dashboard.dart';
import 'package:gemini_photography/presentation/state/app_dependencies.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';

void main() {
  group('CmsDashboard Specials, Blackout Dates & Studio Controls', () {
    testComponents('photographer can toggle specials, block dates, and update studio controls', (
      tester,
    ) async {
      final deps = AppDependencies.seeded(clock: () => DateTime(2027, 1, 10));

      tester.pumpComponent(
        CmsDashboard(
          controller: deps.cmsController,
          onBackToSite: () {},
        ),
      );

      // Switch to Specials tab and create a new discount
      await tester.click(find.byKey(const ValueKey('cms-tab-specials')));
      expect(find.text('Discounts & Specials'), findsOneComponent);

      deps.cmsController.setNewSpecialTitle('Autumn Portrait Special');
      deps.cmsController.setNewSpecialCode('AUTUMN20');
      deps.cmsController.setNewSpecialPercent(20);
      await tester.click(find.byKey(const ValueKey('cms-add-special-btn')));
      expect(find.text('Autumn Portrait Special'), findsOneComponent);

      // Switch to Schedule & Blackouts tab and block an open weekday
      await tester.click(find.byKey(const ValueKey('cms-tab-calendar')));
      await tester.click(find.byKey(const ValueKey('cal-day-2027-01-14')));
      deps.cmsController.setBlockReason('Out of town editorial');
      await tester.click(find.byKey(const ValueKey('cms-toggle-block-date')));
      expect(deps.studioSettingsRepository.isDateBlocked(DateTime(2027, 1, 14)), isTrue);

      // Switch to Studio Controls tab and toggle accepting bookings
      await tester.click(find.byKey(const ValueKey('cms-tab-studio')));
      expect(find.text('Studio Controls & Policies'), findsOneComponent);
      await tester.click(find.byKey(const ValueKey('cms-toggle-accepting-bookings')));
      expect(deps.studioSettingsRepository.getSettings().acceptingBookings, isFalse);
    });
  });
}
