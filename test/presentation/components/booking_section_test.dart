import 'package:gemini_photography/presentation/components/booking_section.dart';
import 'package:gemini_photography/presentation/state/app_dependencies.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';

void main() {
  group('BookingSection', () {
    testComponents('updates NAD total with add-ons, validates form, and displays receipt', (
      tester,
    ) async {
      final deps = AppDependencies.seeded(clock: () => DateTime(2027, 1, 10));
      final controller = deps.bookingController;

      tester.pumpComponent(
        BookingSection(
          controller: controller,
          onOpenCms: () {},
        ),
      );

      // Default featured package is Signature Lifestyle Story (N$5,500)
      expect(find.text('Reserve Your Session'), findsOneComponent);
      expect(find.text('N\$5,500'), findsComponents);

      // Select a specific time slot and verify it stays clearly labeled as selected
      await tester.click(find.byKey(const ValueKey('slot-13:30')));
      expect(find.text('13:30'), findsComponents);
      expect(find.text('✓ Selected'), findsOneComponent);

      // Toggle an add-on (+N$1,100 -> N$6,600)
      await tester.click(find.byKey(const ValueKey('addon-toggle-addon-rush')));
      expect(find.text('N\$6,600'), findsComponents);

      // Attempt submit without client details -> shows validation error
      await tester.click(find.byKey(const ValueKey('booking-submit-btn')));
      expect(find.text('Please enter your full name.'), findsOneComponent);

      // Populate client details and submit
      controller.setClientName('Maya Chen');
      controller.setClientEmail('maya.chen@example.com');
      controller.setClientPhone('+264 81 901 2233');
      controller.setLocationNotes('Natural studio window light');

      await tester.click(find.byKey(const ValueKey('booking-submit-btn')));
      expect(find.text('Session Request Received'), findsOneComponent);
      expect(find.text('Maya Chen'), findsOneComponent);
    });
  });
}
