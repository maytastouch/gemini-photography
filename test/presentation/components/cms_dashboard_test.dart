import 'package:gemini_photography/presentation/components/cms/cms_dashboard.dart';
import 'package:gemini_photography/presentation/state/app_dependencies.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';

void main() {
  group('CmsDashboard', () {
    testComponents('filters bookings, inspects drawer details, updates status, and switches tabs', (
      tester,
    ) async {
      final deps = AppDependencies.seeded(clock: () => DateTime(2027, 1, 10));

      tester.pumpComponent(
        CmsDashboard(
          controller: deps.cmsController,
          onBackToSite: () {},
        ),
      );

      // Overview KPIs and seeded clients visible
      expect(find.text('Studio Overview'), findsOneComponent);
      expect(find.text('Soren Lindqvist'), findsOneComponent);

      // Filter by Pending
      await tester.click(find.byKey(const ValueKey('cms-status-filter-pending')));
      expect(find.text('Soren Lindqvist'), findsOneComponent);
      expect(find.text('Camille Laurent'), findsNothing);

      // Open booking detail drawer for Soren (bk-102)
      await tester.click(find.byKey(const ValueKey('cms-inspect-bk-102')));
      expect(find.byKey(const ValueKey('cms-booking-drawer')), findsOneComponent);

      // Confirm the pending booking from the drawer
      await tester.click(find.byKey(const ValueKey('drawer-action-confirm')));
      expect(find.text('Confirmed'), findsComponents);

      // Close drawer
      await tester.click(find.byKey(const ValueKey('drawer-close')));
      expect(find.byKey(const ValueKey('cms-booking-drawer')), findsNothing);

      // Switch to Schedule Calendar tab
      await tester.click(find.byKey(const ValueKey('cms-tab-calendar')));
      expect(find.text('Daily Shoot Agenda'), findsOneComponent);

      // Switch to Client Directory tab
      await tester.click(find.byKey(const ValueKey('cms-tab-clients')));
      expect(find.text('Amara Khumalo'), findsOneComponent);
    });
  });
}
